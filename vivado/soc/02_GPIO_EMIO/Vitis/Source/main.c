#include "xparameters.h"
#include "xstatus.h"
#include <xil_printf.h>
#include "xgpiops.h"
#include "sleep.h"

//define GPIO_DEVICE_ID
#define GPIO_DEVICE_ID  XPAR_XGPIOPS_0_DEVICE_ID

#define EMIO_LED0       54
#define EMIO_LED1       55
#define EMIO_LED2       56
#define EMIO_LED3       57

#define EMIO_BANK       2

XGpioPs Gpio;   /* The driver instance for GPIO Device. */

int main(void)
{
    int Status;
    int count = 1;

    XGpioPs_Config *ConfigPtr;
    print("EMIO LED Flash Test! \r\n");

    ConfigPtr = XGpioPs_LookupConfig(GPIO_DEVICE_ID);
    Status = XGpioPs_CfgInitialize(&Gpio, ConfigPtr,
            ConfigPtr->BaseAddr);
    if (Status != XST_SUCCESS) {
            return XST_FAILURE;
        }

    //Set the direction for the pin to be output and
    XGpioPs_SetDirectionPin(&Gpio, EMIO_LED0, 1);
    XGpioPs_SetDirectionPin(&Gpio, EMIO_LED1, 1);
    XGpioPs_SetDirectionPin(&Gpio, EMIO_LED2, 1);
    XGpioPs_SetDirectionPin(&Gpio, EMIO_LED3, 1);

    //Enable the Output enable for the LED Pin.
    XGpioPs_SetOutputEnablePin(&Gpio, EMIO_LED0, 1);
    XGpioPs_SetOutputEnablePin(&Gpio, EMIO_LED1, 1);
    XGpioPs_SetOutputEnablePin(&Gpio, EMIO_LED2, 1);
    XGpioPs_SetOutputEnablePin(&Gpio, EMIO_LED3, 1);

    XGpioPs_WritePin(&Gpio, EMIO_LED0, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED1, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED2, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED3, 0x0);

    while(count < 11)
    {
        int i = 1;
        for(i = 1; i < 5 ;i++)
        {
            switch(i)
            {
                case 1 :
                {
                    XGpioPs_Write(&Gpio, EMIO_BANK, 1 << 0);
                    sleep(1);
                    XGpioPs_Write(&Gpio, EMIO_BANK, 0 << EMIO_LED0);
                    printf("%d.Successfully ran EMIO_LED1!\r\n",count);
                    break;
                }

                case 2 :
                {
                    XGpioPs_Write(&Gpio, EMIO_BANK, 1 << 1);
                    sleep(1);
                    XGpioPs_Write(&Gpio, EMIO_BANK, 0 << EMIO_LED1);
                    printf("%d.Successfully ran EMIO_LED2!\r\n",count);
                    break;
                }
                case 3 :
                {
                    XGpioPs_Write(&Gpio, EMIO_BANK, 1 << 2);
                    sleep(1);
                    XGpioPs_Write(&Gpio, EMIO_BANK, 0 << EMIO_LED2);
                    printf("%d.Successfully ran EMIO_LED3!\r\n",count);
                    break;
                }
                case 4:
                {
                    XGpioPs_Write(&Gpio, EMIO_BANK, 1 << 3);
                    sleep(1);
                    XGpioPs_Write(&Gpio, EMIO_BANK, 0 << EMIO_LED3);
                    printf("%d.Successfully ran EMIO_LED4!\r\n",count);
                    break;
                }
                default:
                    {
                        XGpioPs_Write(&Gpio, EMIO_BANK, 0x0);
                        break;
                    }
            }
        }

        printf("Successfully ran %d Times GPIO_EMIO Test!\r\n",count);
        sleep(1);
        count++;
    }

    XGpioPs_WritePin(&Gpio, EMIO_LED0, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED1, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED2, 0x0);
    XGpioPs_WritePin(&Gpio, EMIO_LED3, 0x0);
    print("Successfully Finished EMIO Test!\r\n");

    return XST_SUCCESS;
}
