#include "vga.h"
#include "timer_interrupt.h"

// Timer interrupt.
XTmrCtr VGA_TimerInstancePtr;

// Image buffers.
int NUM_BYTES_BUFFER = 5242880;
int* displayed_image_buffer =  (int *)0x00900000;
int* stored_image_buffer = (int *)0x018D2008;

// Refresh.
int refresh_rate = 0xFFC9117F; // 30 fps.
//int refresh_rate = 0xFFE17B7F; //60 fps.

// Return buffer pointers.
int* VGA_GetStoredBuffer()
{
	return stored_image_buffer;
}

int* VGA_GetDisplayedBuffer()
{
	return displayed_image_buffer;
}

int VGA_GetBufferSize()
{
	return NUM_BYTES_BUFFER;
}

// Interrupt handler.
void VGA_Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber)
{
	XTmrCtr_Stop(data,TmrCtrNumber);
	XTmrCtr_Reset(data,TmrCtrNumber);
	//Update Stuff
	VGA_Main(stored_image_buffer);
	//Restart.
	Timer_Interrupt_Start(&VGA_TimerInstancePtr, 0);
}

// Clear buffers, setup interrupt.
void VGA_Initialize()
{
	// Setup interrupt.
	Timer_Interrupt_Initialize(&VGA_TimerInstancePtr, refresh_rate, &VGA_Timer_InterruptHandler);

	// Clear buffers.
	for(int y=0; y<VGA_HEIGHT; y++)
	{
		for(int x=0; x<VGA_WIDTH; x++)
		{
			displayed_image_buffer[y*VGA_WIDTH + x] = 0;
			stored_image_buffer[y*VGA_WIDTH + x] = 0;
		}
	}

	// Start interrupt.
	Timer_Interrupt_Start(&VGA_TimerInstancePtr, 0);
}

// Copy buffer to display buffer.
void VGA_Main(int* buffer)
{
	memcpy(displayed_image_buffer, buffer, NUM_BYTES_BUFFER);
}
