#include "vga.h"
#include "timer_interrupt.h"
#include "render.h"

// Image buffers.
int NUM_BYTES_BUFFER = 5242880;
int* buffer_displayed =  (int *)0x00900000;
int* buffer_back = (int *)0x018D2008;
int* buffer_storage_1 = (int*) 0x020BB00C;

// Return buffer pointers.
int VGA_GetBufferSize()
{
	return NUM_BYTES_BUFFER;
}

int* VGA_GetBackBuffer()
{
	return buffer_back;
}

int* VGA_GetDisplayedBuffer()
{
	return buffer_displayed;
}

int* VGA_GetStorageBuffer(StorageBuffers buffer){
	switch(buffer) {
	case BUFFER_1:
		return buffer_storage_1;
		break;
	default:
		return buffer_storage_1;
		break;
	}
}

// Clear buffers, setup interrupt.
void VGA_Initialize(XTmrCtr* VGA_TimerInstancePtr, XTmrCtr_Handler VGA_Timer_InterruptHandler, int timerDuration)
{
	// Setup interrupt.
	Timer_Interrupt_Initialize(VGA_TimerInstancePtr, timerDuration, VGA_Timer_InterruptHandler);

	// Clear buffers.
	for(int y=0; y<VGA_HEIGHT; y++)
	{
		for(int x=0; x<VGA_WIDTH; x++)
		{
			buffer_displayed[y*VGA_WIDTH + x] = 0;
			buffer_back[y*VGA_WIDTH + x] = 0;
		}
	}

	// Start interrupt.
	Timer_Interrupt_Start(VGA_TimerInstancePtr, 0);
}

// Copy buffer to display buffer.
void VGA_Main(int* buffer)
{
	memcpy(buffer_displayed, buffer, NUM_BYTES_BUFFER);
}
