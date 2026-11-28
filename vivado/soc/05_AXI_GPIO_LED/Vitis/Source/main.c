#include "xparameters.h"
#include "xgpiops.h"
#include "xgpio.h"
#include "xscugic.h"
#include "xil_exception.h"
#include <xil_printf.h>
#include "sleep.h"

/************************** Constant Definitions *****************************/

#define GPIOPS_DEVICE_ID    XPAR_XGPIOPS_0_DEVICE_ID
#define AXI_GPIO_DEVICE_ID  XPAR_AXI_GPIO_0_DEVICE_ID
#define SCUGIC_ID           XPAR_SCUGIC_0_DEVICE_ID

#define AXI_GPIO_INT_ID     XPAR_FABRIC_GPIO_0_VEC_ID

#define EMIO_LED      54
#define KEY_CHANNEL1  1
#define KEY_CH1_MASK  XGPIO_IR_CH1_MASK

/************************** Function Prototypes ******************************/
void instance_init(void);
int setup_interrupt_system(XScuGic *gic_inst_ptr,
                           XGpio *axi_gpio_inst_ptr,
                           u16 AXI_GpioIntrId);
static void intr_handler(void *callback_ref);

/************************** Global Variables *********************************/
XGpioPs gpiops_inst;
XGpio   axi_gpio_inst;
XScuGic scugic_inst;

int led_value = 0;
volatile int key_event = 0;
u16 time = 0;

/************************** Function Definitions *****************************/

int main(void)
{
    int status;

    instance_init();

    xil_printf("AXI GPIO interrupt test\r\n");

    /* EMIO LED configuration */
    XGpioPs_SetDirectionPin(&gpiops_inst, EMIO_LED, 1);
    XGpioPs_SetOutputEnablePin(&gpiops_inst, EMIO_LED, 1);
    XGpioPs_WritePin(&gpiops_inst, EMIO_LED, led_value);

    status = setup_interrupt_system(&scugic_inst,
                                    &axi_gpio_inst,
                                    AXI_GPIO_INT_ID);
    if (status != XST_SUCCESS)
    {
        xil_printf("Interrupt setup failed\r\n");
        return XST_FAILURE;
    }

    while (1)
    {
    	if (key_event)
    	{
    	    usleep(20000);  // 20 ms debounce

    	    u32 key_val = XGpio_DiscreteRead(&axi_gpio_inst, KEY_CHANNEL1);
    	    if ((key_val & 0x1) == 0)
    	    {
    	        time++;
    	        xil_printf("%d. AXI GPIO Interrupt Test\r\n", time);

    	        led_value ^= 1;
    	        XGpioPs_WritePin(&gpiops_inst, EMIO_LED, led_value);
    	    }

    	    key_event = 0;
    	}
    }
}

/* Initialise */
void instance_init(void)
{
    XScuGic_Config  *scugic_cfg_ptr;
    XGpioPs_Config  *gpiops_cfg_ptr;

    scugic_cfg_ptr = XScuGic_LookupConfig(SCUGIC_ID);
    XScuGic_CfgInitialize(&scugic_inst,
                          scugic_cfg_ptr,
                          scugic_cfg_ptr->CpuBaseAddress);

    gpiops_cfg_ptr = XGpioPs_LookupConfig(GPIOPS_DEVICE_ID);
    XGpioPs_CfgInitialize(&gpiops_inst,
                          gpiops_cfg_ptr,
                          gpiops_cfg_ptr->BaseAddr);

    XGpio_Initialize(&axi_gpio_inst, AXI_GPIO_DEVICE_ID);
}

/* Interrupt system configuration */
int setup_interrupt_system(XScuGic *gic_inst_ptr,
                           XGpio *axi_gpio_inst_ptr,
                           u16 AXI_GpioIntrId)
{
    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
        (Xil_ExceptionHandler)XScuGic_InterruptHandler,
        gic_inst_ptr);
    Xil_ExceptionEnable();

    XScuGic_SetPriorityTriggerType(gic_inst_ptr,
                                  AXI_GpioIntrId,
                                  0xA0,
                                  0x01);

    XScuGic_Connect(gic_inst_ptr,
                    AXI_GpioIntrId,
                    (Xil_ExceptionHandler)intr_handler,
                    (void *)axi_gpio_inst_ptr);

    XScuGic_Enable(gic_inst_ptr, AXI_GpioIntrId);

    /* AXI GPIO configuration */
    XGpio_SetDataDirection(axi_gpio_inst_ptr,
                           KEY_CHANNEL1,
                           0xFFFFFFFF);

    XGpio_InterruptEnable(axi_gpio_inst_ptr, KEY_CH1_MASK);
    XGpio_InterruptGlobalEnable(axi_gpio_inst_ptr);

    return XST_SUCCESS;
}

static void intr_handler(void *callback_ref)
{
	xil_printf(">>> IRQ ENTER <<<\r\n");
	XGpio *gpio = (XGpio *)callback_ref;
    u32 status;

    status = XGpio_InterruptGetStatus(gpio);

    if (status & KEY_CH1_MASK)
    {
        XGpio_InterruptClear(gpio, KEY_CH1_MASK);
        key_event = 1;
    }
}
