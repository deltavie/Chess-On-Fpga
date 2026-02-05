/******************************************************************************/
/*                                                                            */
/* basic_example.c -- Demo project for the PmodJSTK2 IP                       */
/*                                                                            */
/******************************************************************************/
/*                                                                            */
/* Author: Samuel Lowe` modified by Eric Tran                                 */
/* Copyright 2016, Digilent Inc.                                              */
/*                                                                            */
/******************************************************************************/
/* File Description:                                                          */
/*                                                                            */
/* This demo reads the calibrated data from the PmodJSTK2 and prints the X    */
/* and Y values while mapping the axis to the LED. If the buttons on the      */
/* JSTK2 are pressed, the LED will turn green                                 */
/*                                                                            */
/* Data can be received with a serial terminal application connected to your  */
/* board and configured to use the appropriate baud rate below.               */
/*                                                                            */
/******************************************************************************/
/* Revision History:                                                          */
/*                                                                            */
/*    06/27/2016(SamL):     Created                                           */
/*    11/01/2017(atangzwj): Validated for Vivado 2016.4                       */
/*    01/13/2018(atangzwj): Validated for Vivado 2017.4                       */
/*                                                                            */
/******************************************************************************/
/* Baud Rates:                                                                */
/*                                                                            */
/* Microblaze: 9600 or what was specified in UARTlite core                    */
/* Zynq: 115200                                                               */
/*                                                                            */
/******************************************************************************/

// Libraries.
#include <stdio.h>
#include "PmodJSTK2.h"
#include "sleep.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include <stdio.h>
#include <stdlib.h>

// Project files.
#include "joystick.h"
#include "vga.h"
#include "cursor.h"

// Variables.
PmodJSTK2 joystick;

Cursor cursor;
int cursorSpeed = 20;

// Defines.
// Joystick rest value is 128.
#define JOYSTICK_REST_VALUE 128

// Declarations.
void PollJoystick();
void Logic();

int main()
{
	// Initialize.
	JoystickInitialize(&joystick);
	VGA_Initialize();
	// Run.
	xil_printf("\r\nLaunched!\r\n");
	Logic();
	// Cleanup.
	JoysticksCleanup();
	return 0;
}

void PlotLow(int x0, int y0, int x1, int y1){
	int* stored_buffer = VGA_GetStoredBuffer();
	int buffer_bytes = VGA_GetBufferSize();
	int x = x0;
	int y = y0;
	int dx = x1 - x0;
	int dy = y1 - y0;
	int yi = 1;
	if(dy < 0){
		yi = -1;
		dy = -dy;
	}
	int D = 2*dy-dx;
	for(int xStep=0; xStep < abs(dx); xStep++){
		x++;
		// Calculate new position.
		int pixelLocation = (int)(y*VGA_WIDTH+x);
		if (pixelLocation < 0) pixelLocation = 0;
		if (pixelLocation >= buffer_bytes) pixelLocation = buffer_bytes-1;
		// Draw.
		stored_buffer[pixelLocation] = 0xFFFFFF;
		if(D > 0){
			y = y+yi;
			D = D + 2*(dy-dx);
		}else{
			D = D + 2*dy;
		}
	}
}

void PlotHigh(int x0, int y0, int x1, int y1){
	int* stored_buffer = VGA_GetStoredBuffer();
	int buffer_bytes = VGA_GetBufferSize();
	int x = x0;
	int y = y0;
	int dx = x1 - x0;
	int dy = y1 - y0;
	int xi = 1;
	if(dx < 0){
		xi = -1;
		dx = -dx;
	}
	int D = 2*dx-dy;
	for(int yStep=0; yStep < abs(dy); yStep++){
		y++;
		// Calculate new position.
		int pixelLocation = (int)(y*VGA_WIDTH+x);
		if (pixelLocation < 0) pixelLocation = 0;
		if (pixelLocation >= buffer_bytes) pixelLocation = buffer_bytes-1;
		// Draw.
		stored_buffer[pixelLocation] = 0xFFFFFF;
		if(D > 0){
			x = x+xi;
			D = D + 2*(dx-dy);
		}else{
			D = D + 2*dx;
		}
	}
}

void Logic()
{
	//int* stored_buffer = VGA_GetStoredBuffer();
	//int buffer_bytes = VGA_GetBufferSize();
	// Rasterize line.
	int previousX = VGA_WIDTH/2;
	int previousY = VGA_HEIGHT/2;
	while(1)
	{
		PollJoystick();
		// Center (0,0) at center.
		int relativeX = cursor.X + VGA_WIDTH/2;
		int relativeY = cursor.Y + VGA_HEIGHT/2;

		// Raster.
		if(abs(relativeY - previousY) < abs(relativeX - previousX)){
			if(previousX > relativeX){
				PlotLow(relativeX, relativeY, previousX, previousY);
			}else{
				PlotLow(previousX, previousY, relativeX, relativeY);
			}
		}else{
			if(previousY > relativeY){
				PlotHigh(relativeX, relativeY, previousX, previousY);
			}else{
				PlotHigh(previousX, previousY, relativeX, relativeY);
			}
		}
		// Save.
		previousX = relativeX;
		previousY = relativeY;
	}
}

void PollJoystick() {
	JSTK2_Position position;
	JSTK2_DataPacket rawdata;
	float XDelta = 0, YDelta = 0;

	// Get joystick x and y coordinate values
	position = JSTK2_getPosition(&joystick);
	// Get button states
	rawdata = JSTK2_getDataPacket(&joystick);

	// Move cursor based on joystick inputs.
	XDelta = (float)(position.XData - JOYSTICK_REST_VALUE)/JOYSTICK_REST_VALUE * cursorSpeed;
	YDelta = (float)(position.YData - JOYSTICK_REST_VALUE)/JOYSTICK_REST_VALUE * cursorSpeed;
	cursor.X += XDelta;
	cursor.Y -= YDelta; // Invert Y delta.

	char log[100];
	sprintf
	(
		log,
		"X:%+.1f\tY:%+.1f%s%s\r\n",
		cursor.X,
		cursor.Y,
		(rawdata.Jstk != 0) ? "\tJoystick pressed" : " ",
		(rawdata.Trigger != 0) ? "\tTrigger pressed" : " "
	);
	xil_printf
	(
		"%s\r\n",
		log
	);

	if(rawdata.Trigger != 0){
		int* stored_buffer = VGA_GetStoredBuffer();
	for(int y=0; y<VGA_HEIGHT; y++)
		{
			for(int x=0; x<VGA_WIDTH; x++)
			{
				stored_buffer[y*VGA_WIDTH + x] = 0;
			}
		}
	}
	usleep(50000);

	// Set led from btns and axis
	if (rawdata.Jstk != 0 || rawdata.Trigger != 0)
	{
		JSTK2_setLedRGB(&joystick, 0, 255, 0);
	} else {
		JSTK2_setLedRGB(&joystick, position.XData, 0, position.YData);
	}
}

