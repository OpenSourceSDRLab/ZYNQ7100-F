#include "stdio.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "breath_led_ip.h"
#include "xil_io.h"
#include "sleep.h"

#define LED_IP_BASEADDR   XPAR_BREATH_LED_IP_0_S00_AXI_BASEADDR
#define LED_IP_REG0       BREATH_LED_IP_S00_AXI_SLV_REG0_OFFSET
#define LED_IP_REG1       BREATH_LED_IP_S00_AXI_SLV_REG1_OFFSET

// main function
int main()
{
 int freq_flag;      // Frequency state, used to cycle the breathing rate of the LED
 int led_state;      // LED state

 xil_printf("LED User IP Test!\r\n");
 while(1){
     // Switch the breathing rate according to freq_flag
     if(freq_flag == 0){
    	 BREATH_LED_IP_mWriteReg(LED_IP_BASEADDR,LED_IP_REG1,0x80000001);
         freq_flag = 1;
     }
     else{
    	 BREATH_LED_IP_mWriteReg(LED_IP_BASEADDR,LED_IP_REG1,0x80000004);
         freq_flag = 0;
     }
     // Read the current LED switch state: 1 on, 0 off
     led_state = BREATH_LED_IP_mReadReg(LED_IP_BASEADDR,LED_IP_REG0);
     // If the switch is off, turn the breathing LED on
     if(led_state == 0){
    	 BREATH_LED_IP_mWriteReg (LED_IP_BASEADDR, LED_IP_REG0, 1);
         xil_printf("Breath LED ON\r\n");
     }
     sleep(8);
     // Read the current LED switch state: 1 on, 0 off
     led_state = BREATH_LED_IP_mReadReg(LED_IP_BASEADDR,LED_IP_REG0);
     // If the switch is on, turn the breathing LED off
     if(led_state == 1){
    	 BREATH_LED_IP_mWriteReg (LED_IP_BASEADDR, LED_IP_REG0, 0);
         xil_printf("Breath LED OFF\r\n");
     }
     sleep(1);
 }
}
