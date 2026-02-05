lucasdebiasio
lucasdebiasio
Invisible

lucasdebiasio — 6/16/23, 9:42 PM
that should work i tested it on mine
taaibah — 6/16/23, 9:42 PM
ok thank u
4.7 d e f 
Image
b
Image
lucasdebiasio — 6/16/23, 9:46 PM
Do you have 4.7c?
lucasdebiasio — 6/18/23, 6:14 PM
Attachment file type: acrobat
280A3.pdf
1.86 MB
didnt add the matlab plots yet
lucasdebiasio — 6/18/23, 6:51 PM
heres updated with graphs
Attachment file type: acrobat
280A3_Final.pdf
1.91 MB
taaibah — 6/18/23, 7:04 PM
Attachment file type: acrobat
Assignment_3.pdf
5.39 MB
taaibah — 6/18/23, 8:30 PM
Image
taaibah — 6/21/23, 4:06 PM
the values in the table r the relevant ones, and i shared the docs w the scope screenshots earlier. a lot is theoretical work
Attachment file type: acrobat
Lab_2.pdf
2.02 MB
thank
taaibah — 6/29/23, 9:32 PM
Image
Image
i tried sending it as a code snippet but discord doesnt like that
apologies
lucasdebiasio — 6/29/23, 9:32 PM
inconvenient but thats ok
ty very mcuh
taaibah — 6/29/23, 9:33 PM
maybe i can send it in two messages one sec
void execute_itype_except_load(Instruction instruction, Processor *processor) {
    switch (instruction.itype.funct3) {
        /* YOUR CODE HERE */

        case 0x0:
            // addi: rd=rs1+imm
            // Getting index of designation register in array R
            // operation + is signed, but rs1 is unsigned, therefore cast to signed word (sWord)
            // rs1 in processer is 32 bits, but imm is only 12 bits. Therefore sign extend imm
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) +
                sign_extend_number(instruction.itype.imm, 12);
            break;

        case 0x1:
            // slli : rd = rs1 << imm[0:4]
            // getting index of destination register (rd) by shifting rs1 by immediate
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) <<
                sign_extend_number(instruction.itype.imm,12);
            break;

        case 0x2:
            // slti: rd = (rs1 < imm)?1:0
            // conditional operation that compares rs1 and rs2
            // if rs1<rs1 then returns 1 (true), else 0 (false)
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) <
                (instruction.itype.imm)?1:0; 
            break;

        case 0x4:
            // xori: rd=rs1ˆimm
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) ^
                (instruction.itype.imm); 
            break;
case 0x5:
        // shifting by 5 done in lab 2
            switch ((instruction.itype.imm)>>5) { 
                case 0x00:
                    // srli: rd = rs1 >> imm[0:4]
                    // must only take the first 5 bits of immediate [0:4], therefore bitmask with 11111 (0x1F)
                    processor->R[instruction.itype.rd] =
                        ((sWord)processor->R[instruction.itype.rs1]) >>
                        (instruction.itype.imm & 0x1f);
                    break;

                case 0x20:
                    // srai: rd = rs1 >> imm[0:4]
                    // // must only take the first 5 bits of immediate [0:4], therefore bitmask with 11111 (0x1F)
                    processor->R[instruction.itype.rd] =
                        ((sWord)processor->R[instruction.itype.rs1]) >>
                        (sign_extend_number(instruction.itype.imm ,21) & 0x1f);
                    break;

                default:
                    handle_invalid_instruction(instruction);
                    exit(-1);
                    break; 
            }
            break;

        case 0x6:
            // ori: rd=rs1|imm
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) |
                instruction.itype.imm;
            break;

        case 0x7:
            // andi: rd=rs1&imm
            processor->R[instruction.itype.rd] =
                ((sWord)processor->R[instruction.itype.rs1]) &
                instruction.itype.imm;
            break;
        
        default:
            handle_invalid_instruction(instruction);
            exit(-1);
            break; 
    }
    // Program counter: increments by 32 bits (4 bytes)
    processor->PC += 4;
}
taaibah — 6/29/23, 9:49 PM
int sign_extend_number(unsigned int field, unsigned int n) {
  /* YOUR CODE HERE */

  // shift field left by 32-n to make it the msb
  int shift = (field << (32-n));
  // shift back 32-n positions to sign extend the msb 
  shift = shift>>(32-n);
  return shift; 
}
taaibah — 7/17/23, 10:56 AM
Attachment file type: acrobat
Lab_3.pdf
2.41 MB
https://docs.google.com/document/d/1sXrYw544Zj06oJMMBD4tnGKAC6sCKBCbMBto6cwmCGE/edit?usp=sharing
Google Docs: Sign-in
Access Google Docs with a personal Google account or Google Workspace account (for business use).
https://docs.google.com/spreadsheets/d/1-_Cx9twdBEVKiLdnGJRMyWqdjJOnjjY5dAQ44AsaTkQ/edit?usp=sharing
Google Sheets: Sign-in
Access Google Sheets with a personal Google account or Google Workspace account (for business use).
that is most of the lab stuff, lira might have a bit but we can split the parts on the gc later today
lucasdebiasio — 7/17/23, 9:19 PM
Image
lucasdebiasio — 7/22/23, 11:43 PM
Version 4
SHEET 1 1252 680
WIRE 112 -48 32 -48
WIRE 320 -48 192 -48
WIRE 496 -48 320 -48
WIRE 688 -48 496 -48
Expand
Draft1.asc
2 KB
taaibah — 7/22/23, 11:54 PM
ty
one thing about the beta value that might vary is that we should prob look at what the current is at 1mA, 2mA, 500uA
so the graph value for Ic might be a tiny bit off from 1mA for example, like i think it's 1.03mA instead
that way we're using our actual values @ Vce = 3V if that makes sense
it'll make the gain vary a bit but i think that makes sense since it is our experimental results
lucasdebiasio — 7/26/23, 10:21 AM
Image
Image
lucasdebiasio — 10/8/23, 1:38 PM
Attachment file type: code
ensc380_mat1_5to9.m
679 bytes
taaibah — 11/14/23, 11:08 AM
https://github.com/saminmrn/ENSC-351/blob/main/assgn2/as2/LEDs.c
GitHub
ENSC-351/assgn2/as2/LEDs.c at main · saminmrn/ENSC-351
Contribute to saminmrn/ENSC-351 development by creating an account on GitHub.
ENSC-351/assgn2/as2/LEDs.c at main · saminmrn/ENSC-351
lucasdebiasio — 12/13/23, 8:23 PM
Lucas De Biasio is inviting you to a scheduled Zoom meeting.

Topic: Lucas De Biasio's Personal Meeting Room

Join Zoom Meeting
https://us05web.zoom.us/j/6580860081?pwd=aWmBiYpUGfZVtppZmMh4Sn7vnMXPFy.1

Meeting ID: 658 086 0081
Passcode: 6F329n
Zoom Video
Join our Cloud HD Video Meeting
Zoom is the leader in modern enterprise video communications, with an easy, reliable cloud platform for video and audio conferencing, chat, and webinars across mobile, desktop, and room systems. Zoom Rooms is the original software-based conference room solution used around the world in board, conference, huddle, and training rooms, as well as ex...
my discord audio breaks when I use my monitor so just use this
we will have to re-call every hour but whatever
taaibah — 12/13/23, 8:24 PM
let me just send u my link
then we dont have to re log in
lucasdebiasio — 12/13/23, 8:24 PM
ah okok
taaibah — 12/13/23, 8:24 PM
2 mins
it's just updating
lucasdebiasio — 12/13/23, 8:26 PM
ok nw
taaibah — 12/13/23, 8:26 PM
https://sfu.zoom.us/j/6936423666?pwd=aFNWbHBmMkJRVmQvQS85cDVJZ1BoUT09
Zoom Video
Join our Cloud HD Video Meeting
Zoom is the leader in modern enterprise video communications, with an easy, reliable cloud platform for video and audio conferencing, chat, and webinars across mobile, desktop, and room systems. Zoom Rooms is the original software-based conference room solution used around the world in board, conference, huddle, and training rooms, as well as ex...
taaibah — 2/1/25, 11:28 PM
Image
it's like
it should be going upwards lmao
Information: Updating graph... (UID-83)
Warning: Design 'Preprocess' contains 1 high-fanout nets. A fanout number of 1000 will be used for delay calculations involving these nets. (TIM-134)
 
****************************************
Report : reference
Design : Preprocess... (46 KB left)
Expand
message.txt
96 KB
taaibah — 2/6/25, 1:19 PM
#include "xparameters.h"
#include "xgpio.h"
#include "xtmrctr.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_printf.h"
Expand
message.txt
9 KB
﻿
#include "xparameters.h"
#include "xgpio.h"
#include "xtmrctr.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_printf.h"

// Parameter definitions
#define INTC_DEVICE_ID 		XPAR_PS7_SCUGIC_0_DEVICE_ID
#define TMR_DEVICE_ID		XPAR_TMRCTR_0_DEVICE_ID
#define BTNS_DEVICE_ID		XPAR_AXI_GPIO_0_DEVICE_ID
#define LEDS_DEVICE_ID		XPAR_AXI_GPIO_1_DEVICE_ID
#define INTC_GPIO_INTERRUPT_ID XPAR_FABRIC_AXI_GPIO_0_IP2INTC_IRPT_INTR
#define INTC_TMR_INTERRUPT_ID XPAR_FABRIC_AXI_TIMER_0_INTERRUPT_INTR

#define BTN_INT 			XGPIO_IR_CH1_MASK
#define TMR_LOAD			0xF8000000

XGpio LEDInst, BTNInst;
XScuGic INTCInst;
XTmrCtr TMRInst;
static int led_data;
static int btn_value;
static int tmr_count;

// Bar colors in RGB format
unsigned int barColors[6] = {0xFF0000,  // Red
                              0x00FF00,  // Green
                              0x0000FF,  // Blue
                              0xFFFF00,  // Yellow
                              0xFF00FF, // Magenta
							  0xFFFFFF}; // White

int *frameBuffer = (int *)0x00900000;  // Example base address for framebuffer
int screenWidth = 1280;   // screen width
int screenHeight = 1024;  // screen height

//----------------------------------------------------
// PROTOTYPE FUNCTIONS
//----------------------------------------------------
static void BTN_Intr_Handler(void *baseaddr_p);
static void TMR_Intr_Handler(void *baseaddr_p);
static int InterruptSystemSetup(XScuGic *XScuGicInstancePtr);
static int IntcInitFunction(u16 DeviceId, XTmrCtr *TmrInstancePtr, XGpio *GpioInstancePtr);

//----------------------------------------------------
// INTERRUPT HANDLER FUNCTIONS
// - called by the timer, button interrupt, performs
// - LED flashing
//----------------------------------------------------

// Function to render vertical bars on the screen
void renderVerticalBars(int *frameBuffer, int screenWidth, int screenHeight)
{
    int barWidth = screenWidth / 6;  // Divide the screen into 5 equal bars
    int barHeight = screenHeight;

    for (int i = 0; i < 6; i++) {
        // Set the color for the current bar
        unsigned int color = barColors[i];

        // Render each bar in the corresponding section of the screen
        for (int y = 0; y < barHeight; y++) {
            for (int x = i * barWidth; x < (i + 1) * barWidth; x++) {
                frameBuffer[y * screenWidth + x] = color;  // Set pixel color
            }
        }
    }
}

void shiftBarsLeft(){
	// Shift array like circular left
	unsigned int temp = barColors[0];  // Save the first element
	for (int i = 0; i < 5; i++) {
	    barColors[i] = barColors[i + 1];  // Shift each element left
	}
	barColors[5] = temp;  // Place the first element in the last position
	renderVerticalBars(frameBuffer, screenWidth, screenHeight);
}

void shiftBarsRight(){
	 // Circular right shift: Shift all elements to the right, and the last element moves to the first position
	unsigned int temp = barColors[5];  // Save the last element
	for (int i = 5; i > 0; i--) {
		barColors[i] = barColors[i - 1];  // Shift each element to the right
	}
	barColors[0] = temp;  // Place the last element in the first position
	renderVerticalBars(frameBuffer, screenWidth, screenHeight);
}

void BTN_Intr_Handler(void *InstancePtr)
{
	// Disable GPIO interrupts
	XGpio_InterruptDisable(&BTNInst, BTN_INT);
	// Ignore additional button presses
	if ((XGpio_InterruptGetStatus(&BTNInst) & BTN_INT) !=
			BTN_INT) {
			return;
		}
	btn_value = XGpio_DiscreteRead(&BTNInst, 1);
	// Increment counter based on button value
	// Reset if centre button pressed
//	if(btn_value != 1) led_data = led_data + btn_value;
	if(btn_value == 8) {
		shiftBarsRight();
		renderVerticalBars(frameBuffer, screenWidth, screenHeight);
	}
	else if (btn_value == 4) {
		shiftBarsLeft();
		renderVerticalBars(frameBuffer, screenWidth, screenHeight);
	}
	//else led_data = 0;
    //XGpio_DiscreteWrite(&LEDInst, 1, led_data);
    (void)XGpio_InterruptClear(&BTNInst, BTN_INT);
    // Enable GPIO interrupts
    XGpio_InterruptEnable(&BTNInst, BTN_INT);
}

void TMR_Intr_Handler(void *data)
{
	if (XTmrCtr_IsExpired(&TMRInst,0)){
		// Once timer has expired 3 times, stop, increment counter
		// reset timer and start running again
		if(tmr_count == 3){
			XTmrCtr_Stop(&TMRInst,0);
			tmr_count = 0;
			led_data++;
			XGpio_DiscreteWrite(&LEDInst, 1, led_data);
			XTmrCtr_Reset(&TMRInst,0);
			XTmrCtr_Start(&TMRInst,0);

		}
		else tmr_count++;
	}
}

//----------------------------------------------------
// MAIN FUNCTION
//----------------------------------------------------
int main (void)
{
  int status;
  //----------------------------------------------------
  // INITIALIZE THE PERIPHERALS & SET DIRECTIONS OF GPIO
  //----------------------------------------------------

  // Initialise Push Buttons
  status = XGpio_Initialize(&BTNInst, BTNS_DEVICE_ID);
  if(status != XST_SUCCESS) return XST_FAILURE;

  // Set all buttons direction to inputs
  XGpio_SetDataDirection(&BTNInst, 1, 0xFF);


  //----------------------------------------------------
  // SETUP THE TIMER
  //---------------------------------------------------- MIGHT NEED TO CHECK
//  status = XTmrCtr_Initialize(&TMRInst, TMR_DEVICE_ID);
//  if(status != XST_SUCCESS) return XST_FAILURE;
//  XTmrCtr_SetHandler(&TMRInst, TMR_Intr_Handler, &TMRInst);
//  XTmrCtr_SetResetValue(&TMRInst, 0, TMR_LOAD);
//  XTmrCtr_SetOptions(&TMRInst, 0, XTC_INT_MODE_OPTION | XTC_AUTO_RELOAD_OPTION);


  // Initialize interrupt controller
  status = IntcInitFunction(INTC_DEVICE_ID, &TMRInst, &BTNInst);
  if(status != XST_SUCCESS) return XST_FAILURE;

  XTmrCtr_Start(&TMRInst, 0);

  //while(1);
  // Simulate a frame buffer (typically this would be a pointer to the actual display memory)
	int *frameBuffer = (int *)0x00900000;  // Example base address for framebuffer
	int screenWidth = 1280;   // screen width
	int screenHeight = 1024;  // screen height

  	while(0){
//  		renderVerticalBars(frameBuffer, screenWidth, screenHeight);


//  		XTmrCtr_Start(&TimerInstancePtr,0);
//  		while(TIMER_INTR_FLG == false){
//  		}
//
//  		TIMER_INTR_FLG = false;
//
//  		if(loop == 0){
//  			shiftBarsRight();
//  			renderVerticalBars(frameBuffer, screenWidth, screenHeight);
//  		}
//  		else if(loop==1){
//  			shiftBarsRight();
//  			renderVerticalBars(frameBuffer, screenWidth, screenHeight);
//  		}
//  		else if(loop==2){
//  			shiftBarsRight();
//  			renderVerticalBars(frameBuffer, screenWidth, screenHeight);
//  		}
//  		else if(loop==3){
//  			shiftBarsRight();
//  			renderVerticalBars(frameBuffer, screenWidth, screenHeight);
//  		}
//  		else if(loop==4){
//  			shiftBarsRight();
//  			renderVerticalBars(frameBuffer, screenWidth, screenHeight);
//  		}
//  		loop++;
//  		loop = loop % 5;
  	}

  return 0;
}

//----------------------------------------------------
// INITIAL SETUP FUNCTIONS
//----------------------------------------------------

int InterruptSystemSetup(XScuGic *XScuGicInstancePtr)
{
	// Enable interrupt
	XGpio_InterruptEnable(&BTNInst, BTN_INT);
	XGpio_InterruptGlobalEnable(&BTNInst);

	Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
			 	 	 	 	 	 (Xil_ExceptionHandler)XScuGic_InterruptHandler,
			 	 	 	 	 	 XScuGicInstancePtr);
	Xil_ExceptionEnable();


	return XST_SUCCESS;

}

int IntcInitFunction(u16 DeviceId, XTmrCtr *TmrInstancePtr, XGpio *GpioInstancePtr)
{
	XScuGic_Config *IntcConfig;
	int status;

	// Interrupt controller initialisation
	IntcConfig = XScuGic_LookupConfig(DeviceId);
	status = XScuGic_CfgInitialize(&INTCInst, IntcConfig, IntcConfig->CpuBaseAddress);
	if(status != XST_SUCCESS) return XST_FAILURE;

	// Call to interrupt setup
	status = InterruptSystemSetup(&INTCInst);
	if(status != XST_SUCCESS) return XST_FAILURE;

	// Connect GPIO interrupt to handler
	status = XScuGic_Connect(&INTCInst,
					  	  	 INTC_GPIO_INTERRUPT_ID,
					  	  	 (Xil_ExceptionHandler)BTN_Intr_Handler,
					  	  	 (void *)GpioInstancePtr);
	if(status != XST_SUCCESS) return XST_FAILURE;


	// Connect timer interrupt to handler
	status = XScuGic_Connect(&INTCInst,
							 INTC_TMR_INTERRUPT_ID,
							 (Xil_ExceptionHandler)TMR_Intr_Handler,
							 (void *)TmrInstancePtr);
	if(status != XST_SUCCESS) return XST_FAILURE;

	// Enable GPIO interrupts interrupt
	XGpio_InterruptEnable(GpioInstancePtr, 1);
	XGpio_InterruptGlobalEnable(GpioInstancePtr);

	// Enable GPIO and timer interrupts in the controller
	XScuGic_Enable(&INTCInst, INTC_GPIO_INTERRUPT_ID);

	XScuGic_Enable(&INTCInst, INTC_TMR_INTERRUPT_ID);


	return XST_SUCCESS;
}
message.txt
9 KB
