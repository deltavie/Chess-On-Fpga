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
extern "C"
{
	#include "PmodJSTK2.h"
}
#include <stdio.h>
#include "xil_cache.h"
#include "xil_printf.h"
#include <stdio.h>
#include <stdlib.h>
#include <list>
#include <cstdlib>
#include <unistd.h>

// Project files.
#include "joystick.h"
#include "vga.h"
#include "cursor.h"
#include "chessboard.h"
#include "object.h"
#include "render.h"
#include "sprites.h"
#include "timer_interrupt.h"
#include "vec2.h"
#include "sleep_compatible.h"

// Variables.
PmodJSTK2 joystick;

// Cursor(unused)
Cursor cursor;
int cursorSpeed = 16;

// Chess object variables.
int boardObjectsCount = 64;
object boardObjects[64];
int chessPiecesCount = 32;
object chessPieces[32];

// board piece selector.
object selector;
object selector_start;
vec2 selectorCurrentPos;
vec2 selectorStartPos;
bool selector_active = false;
bool selector_debounce = false;
bool joystick_trigger_debounce = false;
bool joystick_button_debounce = false;

// VGA Timer interrupt.
XTmrCtr VGA_TimerInstancePtr;
bool VGA_TIMER_INTR_FLG = false;
//int timerDuration = 0xFFC9117F; // 30 fps.
int timerDuration = 0xFFE17B7F; //60 fps.

// Chess logic object.
chessboard Chessboard;
int boardArray[64]; // Used to convert chess board object into integer array for display.

// Defines.
// Joystick rest value is 128.
#define JOYSTICK_REST_VALUE 128
#define JOYSTICK_DEAD_ZONE 32 // Values to consider the joystick is at rest.

// Declarations
void InitializeChessObjects();
void UpdateChessPieces();
void JoystickControlPoll();

void VGA_Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber);

/*
 * Main function.
 */
int main()
{
	// Initialize.
	xil_printf("\r\nLaunched!\r\n");
	// Initialize peripherals.
	JoystickInitialize(&joystick);
	VGA_Initialize(&VGA_TimerInstancePtr, (XTmrCtr_Handler)VGA_Timer_InterruptHandler, timerDuration);
	// Initialize chess.
	InitializeChessObjects();
	xil_printf("\r\nFinished Launching!\r\n");
	// Run.
	int* drawToBuffer = VGA_GetBackBuffer();
	while(1){
		if(VGA_TIMER_INTR_FLG == true){
			// Poll inputs.
			JoystickControlPoll();
			// Render Stuff
			renderObjects(drawToBuffer);
			//Update Stuff
			VGA_Main(drawToBuffer);
			//Restart.
			Timer_Interrupt_Start(&VGA_TimerInstancePtr, 0);
			JoystickControlPoll();
			VGA_TIMER_INTR_FLG = false;
		}
	}
	// Cleanup.
	JoysticksCleanup();
	return 0;
}

/*
 * Helper functions.
 */
void VGA_Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber)
{
	VGA_TIMER_INTR_FLG = true;
	XTmrCtr_Stop(data,TmrCtrNumber);
	XTmrCtr_Reset(data,TmrCtrNumber);
}

void InitializeChessObjects()
{
	// Setup board.
	int z = 0;
	Sprites::spriteData data;
	for(int x=0; x < 8; x++)
	{
		for(int y=0; y < 8; y++)
		{
			if((x+y)%2 != 0){
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_TILE);
			}else{
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_TILE);
			}
			boardObjects[z].sprite_x = data.x;
			boardObjects[z].sprite_y = data.y;
			boardObjects[z].sprite_width = data.width;
			boardObjects[z].sprite_height = data.height;
			boardObjects[z].render_x = x*64;
			boardObjects[z].render_y = y*64;
			boardObjects[z].render_zIndex = 1;
			addObjectToRender(&boardObjects[z]);
			z++;
		}
	}
	// Setup pieces.
	Chessboard.init();
	for(int x = 0; x < chessPiecesCount; x++){
		chessPieces[x].render_zIndex = 2;
		addObjectToRender(&chessPieces[x]);
	}
	UpdateChessPieces();
	// Setup selector.
	data = Sprites::getSpriteData(Sprites::spriteNames::SELECTOR);
	selector.sprite_x = data.x;
	selector.sprite_y = data.y;
	selector.sprite_width = data.width;
	selector.sprite_height = data.height;
	selector.render_x = selectorCurrentPos.X*64;
	selector.render_y = selectorCurrentPos.Y*64;
	selector.render_zIndex = 3;
	addObjectToRender(&selector);
	data = Sprites::getSpriteData(Sprites::spriteNames::SELECTOR_START);
	selector_start.sprite_x = data.x;
	selector_start.sprite_y = data.y;
	selector_start.sprite_width = data.width;
	selector_start.sprite_height = data.height;
	selector_start.render_x = selectorCurrentPos.X*64;
	selector_start.render_y = selectorCurrentPos.Y*64;
	selector_start.render_Visible = false;
	selector_start.render_zIndex = 4;
	addObjectToRender(&selector_start);
}

// Update chess pieces based on chess board.
void UpdateChessPieces()
{
	// Update board array.
	Chessboard.getBoardArray(boardArray);
	// Update objects and sprites.
	int z = 0;
	Sprites::spriteData data;
	for(int row = 0; row < 8; row++)
	{
		for(int col = 0; col < 8; col++)
		{
			if(z >= chessPiecesCount) break; // already finished each piece.
			int index = row * 8 + col;
			int pieceNum = boardArray[index];
			chessPieces[z].render_Visible = true;
			switch(pieceNum)
			{
			// SWTICH TO PROPER PIECES WHEN FIXED
			case 7:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_PAWN);
				break;
			case 8:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_KNIGHT);
				break;
			case 9:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_BISHOP);
				break;
			case 10:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_ROOK);
				break;
			case 11:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_QUEEN);
				break;
			case 12:
				data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_KING);
				break;
			case 1:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_PAWN);
				break;
			case 2:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_KNIGHT);
				break;
			case 3:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_BISHOP);
				break;
			case 4:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_ROOK);
				break;
			case 5:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_QUEEN);
				break;
			case 6:
				data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_KING);
				break;
			default:
				chessPieces[z].render_Visible = false;
				continue;
				break;
			}
			chessPieces[z].sprite_x = data.x;
			chessPieces[z].sprite_y = data.y;
			chessPieces[z].sprite_width = data.width;
			chessPieces[z].sprite_height = data.height;
			chessPieces[z].render_x = col*64;
			chessPieces[z].render_y = row*64;
			z++;
		}
	}
}

// Poll joystick, convert results to inputs.
void JoystickControlPoll()
{
	JSTK2_Position position;
	JSTK2_DataPacket rawdata;
	// Get joystick x and y coordinate values
	position = JSTK2_getPosition(&joystick);
	// Get button states
	rawdata = JSTK2_getDataPacket(&joystick);
	int joystick_x = position.XData - JOYSTICK_REST_VALUE;
	int joystick_y = position.YData - JOYSTICK_REST_VALUE;
	// Update selector position.
	if(selector_debounce == false)
	{
		// As a selector we only want to move 1 unit each time so we normalize the delta, check for 0/0 case.
		if(std::abs(joystick_x) > JOYSTICK_DEAD_ZONE)
		{
			selector_debounce = true;
			int xDelta = joystick_x/std::abs(joystick_x);
			selectorCurrentPos.X += xDelta;
			selector.render_x = selectorCurrentPos.X*64;
		}
		if(std::abs(joystick_y) > JOYSTICK_DEAD_ZONE)
		{
			selector_debounce = true;
			int yDelta = -joystick_y/std::abs(joystick_y);
			selectorCurrentPos.Y += yDelta;
			selector.render_y = selectorCurrentPos.Y*64;
		}
	}else{
		if(std::abs(joystick_x) < JOYSTICK_DEAD_ZONE && std::abs(joystick_y) < JOYSTICK_DEAD_ZONE)
		{
			selector_debounce = false;
		}
	}
	// Joystick button, activate selector.
	if(joystick_button_debounce == false)
	{
		if(rawdata.Jstk != 0)
		{
			joystick_button_debounce = true;
			if(selector_active == false){
				selector_active = true;
				selectorStartPos.X = selectorCurrentPos.X;
				selectorStartPos.Y = selectorCurrentPos.Y;
				selector_start.render_Visible = true;
				selector_start.render_x = selector.render_x;
				selector_start.render_y = selector.render_y;
			}else{
				// move
				Chessboard.selectPiece(selectorStartPos.Y , selectorStartPos.X );
				Chessboard.makeMove(selectorStartPos.Y , selectorStartPos.X , selectorCurrentPos.Y, selectorCurrentPos.X);
				UpdateChessPieces();
				selector_start.render_Visible = false;
				selector_active = false;
			}
		}
	}else{
		if(rawdata.Jstk == 0)
		{
			joystick_button_debounce = false;
		}
	}
	// Joystick trigger, reset board.
	if(rawdata.Trigger != 0){
		Chessboard.init();
		UpdateChessPieces();
	}
	// Set led from btns and axis
	if (rawdata.Jstk != 0 || rawdata.Trigger != 0)
	{
		JSTK2_setLedRGB(&joystick, 0, 255, 0);
	} else {
		JSTK2_setLedRGB(&joystick, position.XData, 0, position.YData);
	}
}
