#include <stdio.h>
#include "xgpio.h"
#include "xparameters.h"
#include "sleep.h"
#include "xuartps.h"

XGpio FanGpio;

int main() {
    u32 current_rpm;
    u32 duty_setting = 5; // Initial 50% duty cycle [cite: 5]
    u8 input_char;
    int timer_tick = 0;

    // 1. Initialize AXI GPIO
    XGpio_Initialize(&FanGpio, XPAR_AXI_GPIO_0_DEVICE_ID);

    // 2. Set Channel Directions
    // Channel 1 -> gpio_io_o (Output) -> set_freq_step
    XGpio_SetDataDirection(&FanGpio, 1, 0x0);
    // Channel 2 -> gpio2_io_i (Input) -> fan_rpm
    XGpio_SetDataDirection(&FanGpio, 2, 0xFFFFFFFF);

    // Initial Fan Start
    XGpio_DiscreteWrite(&FanGpio, 1, duty_setting);

    // Using \r\n for better terminal compatibility
    printf("\r\n--- Fan Monitoring System (Non-blocking Mode) ---\r\n");
    printf("Instructions: Press 0-9 to adjust duty cycle (No Enter required)\r\n\n");

    while(1) {
        // --- Logic A: Non-blocking UART Check ---
        if (XUartPs_IsReceiveData(XPAR_PS7_UART_0_BASEADDR)) {
            input_char = XUartPs_ReadReg(XPAR_PS7_UART_0_BASEADDR, XUARTPS_FIFO_OFFSET);

            if (input_char >= '0' && input_char <= '9') {
                duty_setting = input_char - '0';
                XGpio_DiscreteWrite(&FanGpio, 1, duty_setting);
                // Print command confirmation on a new line
                printf("\n\r[CMD] Duty cycle set to: %d0%%\r\n", (int)duty_setting);
            }
        }

        // --- Logic B: Periodic RPM Refresh ---
        // Refresh every 1000ms (10 * 100ms) [cite: 7]
        if (timer_tick >= 10) {
            current_rpm = XGpio_DiscreteRead(&FanGpio, 2); // Read RPM from PL [cite: 23, 28, 30]

            // Use \r to refresh the same line in terminal
            printf("\r>> [STAT] RPM: %4lu | Duty Level: %lu    ", current_rpm, duty_setting);
            fflush(stdout);
            timer_tick = 0;
        }

        usleep(100000); // 100ms interval
        timer_tick++;
    }

    return 0;
}
