`timescale 1ns/1ps

module pwm_fan(
    input           sys_clk       , // system clock, default 50 MHz
    input           sys_rst_n     , // active-low reset
    input   [9:0]   set_freq_step , // duty step command: 0~10 => 0%~100%
    input           fan_tach      , // tach input from fan
    output          fan_pwm       , // PWM output to 4-wire fan control pin
    output  [15:0]  fan_rpm         // measured RPM, updated every 1 second
);

// ---------------------------------------------------------------------------
// Parameters
// ---------------------------------------------------------------------------
parameter integer CLK_FREQ_HZ    = 50_000_000;
parameter integer PWM_FREQ_HZ    = 25_000;
parameter integer PULSES_PER_REV = 2;
parameter         PWM_ACTIVE_LOW = 1'b1;
parameter [3:0]   DUTY_STEP_INIT = 4'd5;       // 50%

localparam integer PWM_PERIOD      = CLK_FREQ_HZ / PWM_FREQ_HZ; // 2000 @ 50 MHz
localparam [15:0]  PWM_STEP_UNIT   = PWM_PERIOD / 10;           // 200  @ 50 MHz
localparam integer RPM_WINDOW_CLKS = CLK_FREQ_HZ;               // 1 second

// ---------------------------------------------------------------------------
// Registers / wires
// ---------------------------------------------------------------------------
reg [15:0] pwm_cnt;

reg [2:0]  tach_sync;
reg [31:0] rpm_win_cnt;
reg [15:0] tach_pulse_cnt;
reg [15:0] fan_rpm_r;

wire [3:0]  duty_step;
wire        fan_en;
wire [15:0] duty_cnt;
wire        pwm_raw;
wire        tach_fall;
wire        tach_pulse_inc;
wire [16:0] tach_pulse_cnt_next;
wire [31:0] rpm_calc_now;

// ---------------------------------------------------------------------------
// Duty control: set_freq_step is clamped to 0~10, mapped to 0~100%
// ---------------------------------------------------------------------------
assign duty_step = (set_freq_step >= 10) ? 4'd10 : set_freq_step[3:0];
assign fan_en    = (duty_step != 4'd0);
assign duty_cnt = duty_step * PWM_STEP_UNIT;

// ---------------------------------------------------------------------------
// 25 kHz PWM generation
// ---------------------------------------------------------------------------
always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n)
        pwm_cnt <= 16'd0;
    else if(pwm_cnt == (PWM_PERIOD - 1))
        pwm_cnt <= 16'd0;
    else
        pwm_cnt <= pwm_cnt + 16'd1;
end

assign pwm_raw = (pwm_cnt < duty_cnt);

// 4-wire fan PWM is typically active-low (open-collector style).
assign fan_pwm = fan_en  ? (PWM_ACTIVE_LOW ? ~pwm_raw : pwm_raw)
                         : (PWM_ACTIVE_LOW ? 1'b1    : 1'b0);

// ---------------------------------------------------------------------------
// Tach sync and edge detect (count falling edges)
// ---------------------------------------------------------------------------
always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n)
        tach_sync <= 3'b111;
    else
        tach_sync <= {tach_sync[1:0], fan_tach};
end

assign tach_fall = (tach_sync[2:1] == 2'b10);

// ---------------------------------------------------------------------------
// RPM measure over 1-second window:
// RPM = pulses_in_1s * 60 / PULSES_PER_REV
// ---------------------------------------------------------------------------
assign tach_pulse_inc      = tach_fall && (tach_pulse_cnt != 16'hffff);
assign tach_pulse_cnt_next = tach_pulse_cnt + (tach_pulse_inc ? 17'd1 : 17'd0);
assign rpm_calc_now        = (tach_pulse_cnt_next * 32'd60) / PULSES_PER_REV;

always @(posedge sys_clk or negedge sys_rst_n) begin
    if(!sys_rst_n) begin
        rpm_win_cnt    <= 32'd0;
        tach_pulse_cnt <= 16'd0;
        fan_rpm_r      <= 16'd0;
    end
    else if(rpm_win_cnt == (RPM_WINDOW_CLKS - 1)) begin
        rpm_win_cnt    <= 32'd0;
        tach_pulse_cnt <= 16'd0;

        if(rpm_calc_now > 32'd65535)
            fan_rpm_r <= 16'hffff;
        else
            fan_rpm_r <= rpm_calc_now[15:0];
    end
    else begin
        rpm_win_cnt    <= rpm_win_cnt + 32'd1;
        tach_pulse_cnt <= tach_pulse_cnt_next[15:0];
    end
end

assign fan_rpm = fan_rpm_r;

endmodule
