#include <stdio.h>
#include "xil_types.h"
#include "xtmrctr.h"
#include "xparameters.h"

#include "xil_io.h"
#include "xil_exception.h"
#include "xscugic.h"
#include <stdlib.h>
#include <stdbool.h>

#ifndef vga_h
#define vga_h

// Screen width.
#define VGA_WIDTH 1280
#define VGA_HEIGHT 1024

// Buffers.
enum VGA_Buffers {
	BUFFER_1,
	BUFFER_2,
	STR_BUFFER_1,
	NO_BUFFER
};

// Functions.
void VGA_Initialize(XTmrCtr* VGA_TimerInstancePtr, XTmrCtr_Handler VGA_Timer_InterruptHandler, int timerDuration);

VGA_Buffers VGA_GetAvailableBuffer(); // Get buffer that can be written to.
void VGA_SetWriteCompleteFlag(VGA_Buffers buffer, bool val); // Set write complete flag to buffer.
void VGA_SetReadCompleteFlag(VGA_Buffers buffer, bool val); // Set read complete flag to buffer.
void VGA_AvailableBufferToDisplay(); // Write available buffer to display.

int VGA_GetBufferSize();
int* VGA_GetDisplayedBuffer();
int* VGA_GetBuffer(VGA_Buffers buffer);
#endif
