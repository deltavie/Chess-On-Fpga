#include <stdio.h>
#include <unistd.h>
#include <string.h>  // Added for strlen
#include "xil_types.h"
#include "xtmrctr.h"
#include "xparameters.h"
#include "xil_io.h"
#include "xil_exception.h"
#include "xscugic.h"
#include "xgpio.h"
#include "xuartps.h"
#include <cstdlib>

// Global variables
volatile bool TIMER_INTR_FLG;
volatile int counter = 0;
volatile bool RESET = false;  // Flag for reset request
XScuGic InterruptController;
static XScuGic_Config *GicConfig;
XUartPs Uart;
XGpio Gpio;

// Constants
#define TIMER_DEVICE_ID        XPAR_AXI_TIMER_0_DEVICE_ID
#define TIMER_INTERRUPT_ID     XPAR_FABRIC_AXI_TIMER_0_INTERRUPT_INTR
#define UART_DEVICE_ID         XPAR_PS7_UART_1_DEVICE_ID
#define UART_BAUD_RATE         115200
#define GPIO_DEVICE_ID         XPAR_AXI_GPIO_0_DEVICE_ID
#define BUTTON_CHANNEL         1
#define BUTTON_INTERRUPT_ID    XPAR_FABRIC_AXI_GPIO_0_IP2INTC_IRPT_INTR
#define CLK_FREQ			   XPAR_AXI_TIMER_0_CLOCK_FREQ_HZ
#define COUNT_PERIOD		   10

// Function to safely send a string over UART
void UartSendString(const char *str) {
    int len = strlen(str);
    int sent = 0;
    int remaining = len;
    const u8 *ptr = (const u8 *)str;

    // Send in smaller chunks and wait for completion
    while (remaining > 0) {
        // Send a smaller chunk (32 bytes max at a time)
        int chunk = (remaining > 32) ? 32 : remaining;
        sent = XUartPs_Send(&Uart, (u8*)ptr, chunk);

        // Update pointers and counters
        ptr += sent;
        remaining -= sent;

        // Wait for transmission to complete
        while (XUartPs_IsSending(&Uart)) {
            // Small delay to prevent tight loop
            usleep(100);
        }
    }

    // Extra delay to ensure everything is transmitted
    usleep(1000);
}

// Helper function to clear terminal screen
void ClearTerminal() {
    // Send ANSI escape sequence to clear screen
    UartSendString("\033[2J\033[H");
}

// Helper function to display counter
void PrintCounter() {
    char buffer[100];

    // Format the counter message
    sprintf(buffer, "Counter value: %d\r\n", counter);

    // Send over UART
    UartSendString(buffer);
}

void resetCounter() {
    counter = 0;
    ClearTerminal();  // Use our UART function instead of printf
    UartSendString("Counter has been reset\r\n");
    PrintCounter();
}

// Timer Interrupt Handler
void Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber) {
    // Acknowledge the interrupt
    XTmrCtr_Stop(data, TmrCtrNumber);
    XTmrCtr_Reset(data, TmrCtrNumber);

    // Increment the counter and set flag
    counter++;
    TIMER_INTR_FLG = true;

    // Restart the timer
    XTmrCtr_Start(data, TmrCtrNumber);
}

// Button Interrupt Handler
void Button_InterruptHandler(void *CallbackRef) {
    XGpio *GpioPtr = (XGpio *)CallbackRef;
    u32 Buttons = XGpio_DiscreteRead(GpioPtr, BUTTON_CHANNEL);

    // Clear the interrupt
    XGpio_InterruptClear(GpioPtr, BUTTON_CHANNEL);

    // Check if reset button was pressed
    if (Buttons == 8) {
        RESET = true;
    }
}

// Setup UART
int SetupUart() {
    XUartPs_Config *UartConfig;
    int Status;

    // Look up hardware configuration for device
    UartConfig = XUartPs_LookupConfig(UART_DEVICE_ID);
    if (NULL == UartConfig) {
        return XST_FAILURE;
    }

    // Initialize the device
    Status = XUartPs_CfgInitialize(&Uart, UartConfig, UartConfig->BaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Configure the UART options
    // 8 data bits, 1 stop bit, no parity, no flow control
    XUartPs_SetOptions(&Uart, XUARTPS_OPTION_RESET_RX | XUARTPS_OPTION_RESET_TX);

    // Set the baud rate
    Status = XUartPs_SetBaudRate(&Uart, UART_BAUD_RATE);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Wait for any configuration changes to take effect
    usleep(10000);

    return XST_SUCCESS;
}

// Setup Interrupts
int SetUpInterruptSystem(XScuGic *XScuGicInstancePtr) {
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
        (Xil_ExceptionHandler)XScuGic_InterruptHandler,
        XScuGicInstancePtr);
    Xil_ExceptionEnable();
    return XST_SUCCESS;
}

int ScuGicInterrupt_Init(u16 DeviceId, XTmrCtr *TimerInstancePtr) {
    int Status;

    // Initialize the interrupt controller driver
    GicConfig = XScuGic_LookupConfig(DeviceId);
    if (NULL == GicConfig) {
        return XST_FAILURE;
    }

    Status = XScuGic_CfgInitialize(&InterruptController, GicConfig,
        GicConfig->CpuBaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    Status = SetUpInterruptSystem(&InterruptController);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Connect timer interrupt to handler
    Status = XScuGic_Connect(&InterruptController,
        TIMER_INTERRUPT_ID,
        (Xil_ExceptionHandler)XTmrCtr_InterruptHandler,
        (void *)TimerInstancePtr);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Connect button interrupt to handler
    Status = XScuGic_Connect(&InterruptController,
        BUTTON_INTERRUPT_ID,
        (Xil_ExceptionHandler)Button_InterruptHandler,
        (void *)&Gpio);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    return XST_SUCCESS;
}

int main() {
    XTmrCtr TimerInstancePtr;
    int Status;

    // Initialize UART
    Status = SetupUart();
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    // Initialize GPIO for buttons
    Status = XGpio_Initialize(&Gpio, GPIO_DEVICE_ID);
    if (Status != XST_SUCCESS) {
        UartSendString("GPIO initialization failed\r\n");
        return XST_FAILURE;
    }

    // Set GPIO direction for buttons (input)
    XGpio_SetDataDirection(&Gpio, BUTTON_CHANNEL, 0xFF);

    // Enable GPIO interrupts for buttons
    XGpio_InterruptEnable(&Gpio, BUTTON_CHANNEL);
    XGpio_InterruptGlobalEnable(&Gpio);

    // Send initial message in smaller chunks with delays
    UartSendString("Timer Counter Application Started\r\n");

    // Initialize the timer counter
    Status = XTmrCtr_Initialize(&TimerInstancePtr, TIMER_DEVICE_ID);
    if (Status != XST_SUCCESS) {
        UartSendString("Timer initialization failed\r\n");
        return XST_FAILURE;
    }

    // Set the timer handler
    XTmrCtr_SetHandler(&TimerInstancePtr,
        (XTmrCtr_Handler)Timer_InterruptHandler,
        &TimerInstancePtr);

    // Configure timer for 10-second interval
    // Adjust value based on your timer clock frequency
    u32 timercount = CLK_FREQ*COUNT_PERIOD;
    u32 timerLoadValue = 0xFFFFFFFF - timercount; // 10 seconds at 120MHz

    // Setup Timer options
    XTmrCtr_SetResetValue(&TimerInstancePtr, 0, timerLoadValue);
    XTmrCtr_SetOptions(&TimerInstancePtr, 0,
        XTC_INT_MODE_OPTION | XTC_AUTO_RELOAD_OPTION);

    // Initialize Interrupts
    Status = ScuGicInterrupt_Init(XPAR_PS7_SCUGIC_0_DEVICE_ID, &TimerInstancePtr);
    if (Status != XST_SUCCESS) {
        UartSendString("Interrupt setup failed\r\n");
        return XST_FAILURE;
    }

    // Enable interrupts for both timer and buttons
    XScuGic_Enable(&InterruptController, TIMER_INTERRUPT_ID);
    XScuGic_Enable(&InterruptController, BUTTON_INTERRUPT_ID);
    XScuGic_SetPriorityTriggerType(&InterruptController, BUTTON_INTERRUPT_ID, 0xa0, 3);

    // Start the timer
    XTmrCtr_Start(&TimerInstancePtr, 0);

    UartSendString("Timer started. Counter will increment every 10 seconds.\r\n");

    // Print initial counter value
    PrintCounter();

    // Main loop
    while(1) {
        if (RESET) {
            resetCounter();
            RESET = false;
        }
        if(TIMER_INTR_FLG) {
            // Display the counter value
            PrintCounter();
            TIMER_INTR_FLG = false;
        }
        // Sleep to reduce CPU usage
        usleep(100000); // 100ms sleep
    }

    return 0;
}
