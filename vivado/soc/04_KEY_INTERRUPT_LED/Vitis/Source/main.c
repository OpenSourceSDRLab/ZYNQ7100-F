#include "xparameters.h"
#include "xgpiops.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xplatform_info.h"
#include <xil_printf.h>
#include "sleep.h"

#define GPIO_DEVICE_ID		XPAR_XGPIOPS_0_DEVICE_ID
#define INTC_DEVICE_ID		XPAR_SCUGIC_SINGLE_DEVICE_ID
#define GPIO_INTERRUPT_ID	XPAR_XGPIOPS_0_INTR

#define EMIO_LED1		54
#define EMIO_KEY1		58

static XGpioPs Gpio; /* The Instance of the GPIO Driver */
static XScuGic Intc; /* The Instance of the Interrupt Controller Driver */

static int GpioIntr_Init(XScuGic *Intc, XGpioPs *Gpio,u16 DeviceId, u32 Input_Pin ,u32 Output_Pin, u16 GpioIntrId);
static void IntrHandler(void *CallBackRef);
static int SetupInterruptSystem(XScuGic *Intc, XGpioPs *Gpio, u32 Input_Bank_Pin, u16 GpioIntrId);

u32 key_press;
u32 LED_Value;
u32 Time;

int main(void)
{
	int Status;

	xil_printf("GPIO Interrupt Test! \r\n");

	Status = GpioIntr_Init(&Intc, &Gpio,GPIO_DEVICE_ID,EMIO_KEY1,EMIO_LED1,INTC_DEVICE_ID);

	if (Status != XST_SUCCESS) {
		xil_printf("GPIO Interrupt Example Test Failed\r\n");
		return XST_FAILURE;
	}
	while(1)
	{
		if (key_press)
		{
			usleep(2000);
			if (XGpioPs_ReadPin(&Gpio,EMIO_KEY1) == 0)
			{
				Time++;
				LED_Value = !LED_Value;
				XGpioPs_WritePin(&Gpio, EMIO_LED1, LED_Value);
				xil_printf("%d.Successfully ran GPIO Interrupt Test\r\n", Time);
			}
		}
		key_press = FALSE;
		XGpioPs_IntrClearPin(&Gpio, EMIO_KEY1);
		XGpioPs_IntrEnablePin(&Gpio, EMIO_KEY1);
	}

	return XST_SUCCESS;
}

//��ʼ��GPIO���ж�
int GpioIntr_Init(XScuGic *Intc, XGpioPs *Gpio, u16 DeviceId, u32 Input_Pin ,u32 Output_Pin, u16 GpioIntrId)
{
	XGpioPs_Config *ConfigPtr;
	int Status;

	/* Initialize the Gpio driver. */
	ConfigPtr = XGpioPs_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		return XST_FAILURE;
	}

	XGpioPs_CfgInitialize(Gpio, ConfigPtr, ConfigPtr->BaseAddr);

	Status = XGpioPs_SelfTest(Gpio);
	if (Status != XST_SUCCESS) {
		return XST_FAILURE;
	}

	/* Set the direction for the specified pin to be input */
	XGpioPs_SetDirectionPin(Gpio, Input_Pin, 0x0);

	/* Set the direction for the specified pin to be output. */
	XGpioPs_SetDirectionPin(Gpio, Output_Pin, 1);
	XGpioPs_SetOutputEnablePin(Gpio, Output_Pin, 1);
	XGpioPs_WritePin(Gpio, Output_Pin, 0x0);

	//��ʼ���ж�ϵͳ
	Status = SetupInterruptSystem(Intc, Gpio,Input_Pin, GPIO_INTERRUPT_ID);

	if (Status != XST_SUCCESS) {
		return XST_FAILURE;
	}

	return XST_SUCCESS;
}


//��ʼ��GIC�жϿ�����
static int SetupInterruptSystem(XScuGic *GicInstancePtr, XGpioPs *Gpio,u32 Input_Bank_Pin,u16 GpioIntrId)
{
	int Status;

	XScuGic_Config *IntcConfig; /* Instance of the interrupt controller */

	//1����ʼ���쳣��������
	Xil_ExceptionInit();

	//2����ʼ���жϿ�����
	IntcConfig = XScuGic_LookupConfig(INTC_DEVICE_ID);
	if (NULL == IntcConfig) {
		return XST_FAILURE;
	}

	Status = XScuGic_CfgInitialize(GicInstancePtr, IntcConfig,
					IntcConfig->CpuBaseAddress);
	if (Status != XST_SUCCESS) {
		return XST_FAILURE;
	}

	//3��ע���쳣�����ص�����
	Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
				(Xil_ExceptionHandler)XScuGic_InterruptHandler,
				GicInstancePtr);
	Xil_ExceptionEnable();

	//4����GIC��ʹ��GPIO�ж�
	XScuGic_Enable(GicInstancePtr,GpioIntrId);
	//4����GIC�����Ӷ�Ӧ���ж�ID��Ҳ�������жϴ�������
	Status = XScuGic_Connect(GicInstancePtr, GpioIntrId,
				(Xil_ExceptionHandler)IntrHandler,
				(void *)Gpio);

	if (Status != XST_SUCCESS) {
		return Status;
	}

	//5������GPIO�жϴ�����ʽ
	XGpioPs_SetIntrTypePin(Gpio, Input_Bank_Pin, XGPIOPS_IRQ_TYPE_EDGE_FALLING);
	//6��ʹ��GPIO�ж�
	XGpioPs_IntrEnablePin(Gpio, Input_Bank_Pin);

	return XST_SUCCESS;
}

//�жϴ�������
static void IntrHandler(void *CallBackRef)
{
	XGpioPs *Gpio = (XGpioPs *)CallBackRef;

	if (XGpioPs_IntrGetStatusPin(Gpio, EMIO_KEY1))
	{
		key_press = TRUE;
		XGpioPs_IntrDisablePin(Gpio, EMIO_KEY1);
	}
}
