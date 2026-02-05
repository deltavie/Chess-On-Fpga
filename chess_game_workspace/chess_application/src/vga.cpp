#include "vga.h"
#include "timer_interrupt.h"
#include "shared_ddr.h"

// function definitions
void VGA_Main(int* buffer);

// Image buffers.
int NUM_BYTES_BUFFER = 5242880;
int* vga_buffer_displayed = (int *)0x00900000;
int* vga_buffer_1 = (int *)0x018D2008;
int* vga_buffer_2 = (int *)0x028A4010;
int* buffer_storage_1 = (int*) 0x020BB00C;

/*
 *
 * RENDER SYNCING BETWEEN THREADS
 *
 */

// flags to sync rendering
bool *BUFFER_1_WRITE_COMPLETE = (bool*) BUFFER_1_WRITE_COMPLETE_PTR;
bool *BUFFER_1_READ_COMPLETE = (bool*) BUFFER_1_READ_COMPLETE_PTR;
bool *BUFFER_2_WRITE_COMPLETE = (bool*) BUFFER_2_WRITE_COMPLETE_PTR;
bool *BUFFER_2_READ_COMPLETE = (bool*) BUFFER_2_READ_COMPLETE_PTR;

// Set write flag for buffer.
void VGA_SetWriteCompleteFlag(VGA_Buffers buffer, bool val)
{
	switch(buffer) {
	case BUFFER_1:
		*BUFFER_1_WRITE_COMPLETE = val;
		break;
	case BUFFER_2:
		*BUFFER_2_WRITE_COMPLETE = val;
			break;
	default:
		break;
	}
}

void VGA_SetReadCompleteFlag(VGA_Buffers buffer, bool val)
{
	switch(buffer) {
	case BUFFER_1:
		*BUFFER_1_READ_COMPLETE = val;
		break;
	case BUFFER_2:
		*BUFFER_2_READ_COMPLETE = val;
			break;
	default:
		break;
	}
}

// Return which buffer can be written to, prio buffer 1, return NO_BUFFER if no buffer is available.
VGA_Buffers VGA_GetAvailableBuffer()
{
	if(*BUFFER_1_WRITE_COMPLETE == false && *BUFFER_1_READ_COMPLETE == true)
	{
		return BUFFER_1;
	}else if(*BUFFER_2_WRITE_COMPLETE == false && *BUFFER_2_READ_COMPLETE == true)
	{
		return BUFFER_2;
	}
	return NO_BUFFER;
}

// Copy available buffer to front.
void VGA_AvailableBufferToDisplay()
{
	if(*BUFFER_1_WRITE_COMPLETE == true && *BUFFER_1_READ_COMPLETE == false)
	{
		VGA_Main(vga_buffer_1);
		memset(vga_buffer_1, 0, NUM_BYTES_BUFFER);
		*BUFFER_1_WRITE_COMPLETE = false;
		*BUFFER_1_READ_COMPLETE = true;
	}else if(*BUFFER_2_WRITE_COMPLETE == true && *BUFFER_2_READ_COMPLETE == false)
	{
		VGA_Main(vga_buffer_2);
		memset(vga_buffer_2, 0, NUM_BYTES_BUFFER);
		*BUFFER_2_WRITE_COMPLETE = false;
		*BUFFER_2_READ_COMPLETE = true;
	}
}

/*
 *
 * POINTER RETURNS.
 *
 */

// Return buffer pointers.
int VGA_GetBufferSize()
{
	return NUM_BYTES_BUFFER;
}

int* VGA_GetDisplayedBuffer()
{
	return vga_buffer_displayed;
}

int* VGA_GetBuffer(VGA_Buffers buffer){
	switch(buffer) {
	case BUFFER_1:
		return vga_buffer_1;
		break;
	case BUFFER_2:
			return vga_buffer_2;
			break;
	case STR_BUFFER_1:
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
			vga_buffer_displayed[y*VGA_WIDTH + x] = 0;
			vga_buffer_1[y*VGA_WIDTH + x] = 0;
			vga_buffer_2[y*VGA_WIDTH + x] = 0;
		}
	}

	// Set flags.
	*BUFFER_1_WRITE_COMPLETE = false;
	*BUFFER_1_READ_COMPLETE = true;
	*BUFFER_2_WRITE_COMPLETE = false;
	*BUFFER_2_READ_COMPLETE = true;

	// Start interrupt.
	Timer_Interrupt_Start(VGA_TimerInstancePtr, 0);
}

/*
 *
 * PRIVATE FUNCTIONS
 *
 */

// Copy buffer to display buffer.
void VGA_Main(int* buffer)
{
	memcpy(vga_buffer_displayed, buffer, NUM_BYTES_BUFFER);
}
