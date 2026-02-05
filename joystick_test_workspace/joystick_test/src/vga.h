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

// Functions.
void VGA_Initialize();
void VGA_Main(int* buffer);

int* VGA_GetStoredBuffer();
int* VGA_GetDisplayedBuffer();
int VGA_GetBufferSize();
#endif
