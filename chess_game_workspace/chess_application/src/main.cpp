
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
#include "camera.h"
#include "shared_ddr.h"
#include "objectUpdate.h"
#include "deltaTime.h"
#include "lfsr.h"

// Object headers.
#include "objects/ChessPiece.h"
#include "objects/Coin.h"

// Mostly ui headers.
#include "button.h"
#include "ui/camera_left_right_buttons.h"
#include "ui/reset_game_button.h"
#include "ui/pawn_promotion_menu.h"


//
//
//
// Defines
//
//
//
// Joystick rest value is 128.
#define JOYSTICK_REST_VALUE 128

#define CLOCK_SPEED XPAR_AXI_TIMER_0_CLOCK_FREQ_HZ
#define GAME_CYCLES_PER_SECOND 120



//
//
//
// Objects
//
//
//
PmodJSTK2 joystick;

//
// Cursor
//
Cursor cursor_object;
vec2 cursorDisplayPos;
int cursorSpeed = 256; // Pixels/second

//
// Chess object variables.
//
int boardObjectsCount = 64;
object boardObjects[64];
int chessPiecesCount = 32;
ChessPiece chessPieces[32];

//
// board piece selector.
//
object selector;
vec2 selectorCurrentPos;
vec2 selectorStartPos;
vec2 selectorFinishPos;
bool joystick_button_down = false;
unsigned int joystick_button_cycles_since_released = 0;
bool joystick_top_button_down = false;
unsigned int joystick_top_button_cycles_since_released = 0;

//
// coin.
//
Coin coin;

//
// game logic and timers
//
bool GAME_STARTED_FLG = false;
float whiteSeconds = 300;
float blackSeconds = 300;

//
// EXTRA UI OBJECTS.
//
// Buttons
Camera_Left_Button camLeftBtn;
Camera_Right_Button camRightBtn;
Reset_Game_Button rstGameBtn;

// Menus
Pawn_Promotion_Menu pawnPromotionMenu;


//
// Logic and Render Timer interrupt.
//
XTmrCtr Game_TimerInstancePtr;
int timerDuration = 0xFFFFFFFF-XPAR_AXI_TIMER_0_CLOCK_FREQ_HZ/GAME_CYCLES_PER_SECOND;

bool *GAME_TIMER_INTR_FLG = (bool*) GAME_TIMER_INTR_FLG_PTR;
long unsigned int *deltaTime = (long unsigned int*)DELTA_TIME_PTR;

//
// Chess logic object.
//
chessboard Chessboard;
int boardArray[64]; // Used to convert chess board object into integer array for display.

//
// Camera.
//
Camera* myCamera = getGlobalCamera();



//
//
//
// FUNCTION DECLARATIONS
//
//
//
void Initialize();
void InitializeChessObjects();
void InitializeMiscObjects();
void InitializeUI();

void GetChessPieceSpriteData(Sprites::spriteData* data, ChessPieces::pieces piece);
void UpdateChessPieces();

void JoystickControlPoll();

void Game_Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber);

void ResetGame();
void StartGame();


//
//
//
// MAIN
//
//
//
int main()
{
	// Initialize.
	xil_printf("\r\nLaunched!\r\n");
	Initialize();
	xil_printf("\r\nFinished Launching!\r\n");
	// Run.
	while(1){
		if(*GAME_TIMER_INTR_FLG == true){
			// Mark time delta since last flag.
			markDeltaTime();
			// Turn timers.
			if(GAME_STARTED_FLG)
			{
				if(Chessboard.whitetoMove)
				{
					whiteSeconds -= (float)*deltaTime/1000;
				}else{
					blackSeconds -= (float)*deltaTime/1000;
				}
				if(whiteSeconds <= 0 || blackSeconds <= 0) ResetGame();
			}
			printf("White Time: %f Black Time: %f\r\n", whiteSeconds, blackSeconds);
			// Poll inputs.
			JoystickControlPoll();
			// Render Stuff
			renderObjects(myCamera);
			// Update objects
			updateObjects();
			//Restart.
			Timer_Interrupt_Start(&Game_TimerInstancePtr, 0);
			*GAME_TIMER_INTR_FLG = false;
		}
	}
	// Cleanup.
	JoysticksCleanup();
	return 0;
}



//
//
//
// Timer interrupt.
//
//
//
void Game_Timer_InterruptHandler(XTmrCtr *data, u8 TmrCtrNumber)
{
	*GAME_TIMER_INTR_FLG = true;
	XTmrCtr_Stop(data,TmrCtrNumber);
	XTmrCtr_Reset(data,TmrCtrNumber);
}



//
//
//
// Initialize Game Functions
//
//
//
void Initialize()
{
	// Initialize peripherals.
	JoystickInitialize(&joystick);
	VGA_Initialize(&Game_TimerInstancePtr, (XTmrCtr_Handler)Game_Timer_InterruptHandler, timerDuration);
	// Initialize chess.
	InitializeChessObjects();
	// Initialize UI objects.
	InitializeUI();
	// Initialize misc object.s
	InitializeMiscObjects();
	// Initialize camera.
	myCamera->MoveTo(384,256);
	myCamera->X = 384;
	myCamera->Y = 256;
	myCamera->render_Visible = false;
	addObjectToUpdate(myCamera);
	// Initialize Cursor.
	cursor_object.ScreenSpaceX = VGA_WIDTH/2;
	cursor_object.ScreenSpaceY = VGA_HEIGHT/2;
}

void InitializeMiscObjects()
{
	coin.Init();
	coin.object_x = 64*-15;
	coin.object_y = 64*2;
	addButtonsToCheck(&coin);
	addObjectToUpdate(&coin);
	addObjectToRender(&coin);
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
			boardObjects[z].object_x = x*64;
			boardObjects[z].object_y = y*64;
			boardObjects[z].render_zIndex = 1;
			addObjectToRender(&boardObjects[z]);
			z++;
		}
	}
	// Setup pieces.
	Chessboard.init();
	for(int x = 0; x < chessPiecesCount; x++){
		chessPieces[x].render_zIndex = 5;
		chessPieces[x].Init();
		addObjectToRender(&chessPieces[x]);
		addObjectToUpdate(&chessPieces[x]);
		addButtonsToCheck(&chessPieces[x]);
	}
	UpdateChessPieces();
}

void InitializeUI()
{
	Sprites::spriteData data;
	// Setup selector.
	data = Sprites::getSpriteData(Sprites::spriteNames::SELECTOR);
	selector.sprite_x = data.x;
	selector.sprite_y = data.y;
	selector.sprite_width = data.width;
	selector.sprite_height = data.height;
	selector.object_x = selectorCurrentPos.X*64;
	selector.object_y = selectorCurrentPos.Y*64;
	selector.render_zIndex = 3;
	addObjectToRender(&selector);
	// Setup cursor.
	data = Sprites::getSpriteData(Sprites::spriteNames::CURSOR);
	cursor_object.sprite_x = data.x;
	cursor_object.sprite_y = data.y;
	cursor_object.sprite_width = data.width;
	cursor_object.sprite_height = data.height;
	cursor_object.object_x = selectorCurrentPos.X*64;
	cursor_object.object_y = selectorCurrentPos.Y*64;
	cursor_object.render_zIndex = 99;
	addObjectToRender(&cursor_object);
	// Buttons.
	// Left/right buttons.
	camLeftBtn.Init();
	camLeftBtn.object_x = 64*-2;
	camLeftBtn.object_y = 64*3+32;
	addButtonsToCheck(&camLeftBtn);
	addObjectToRender(&camLeftBtn);
	camRightBtn.Init();
	camRightBtn.object_x = 64*-8;
	camRightBtn.object_y = 64*3+32;
	addButtonsToCheck(&camRightBtn);
	addObjectToRender(&camRightBtn);
	// Reset button.
	rstGameBtn.Init();
	rstGameBtn.object_x = 64*9;
	rstGameBtn.object_y = 64*3+32;
	addButtonsToCheck(&rstGameBtn);
	addObjectToRender(&rstGameBtn);
	// Menus.
	pawnPromotionMenu.Init();
	addButtonsToCheck(&pawnPromotionMenu);
	addObjectToRender(&pawnPromotionMenu);
}



//
//
//
// Game logic functions
//
//
//
// Reset the chessboard timers and flags.
void ResetGame()
{
	Chessboard.init();
	UpdateChessPieces();
	GAME_STARTED_FLG = false;
	whiteSeconds = 300;
	blackSeconds = 300;
}

void StartGame()
{
	GAME_STARTED_FLG = true;
}

// Get sprite data based on piece number.
void GetChessPieceSpriteData(Sprites::spriteData* data, ChessPieces::pieces piece)
{
	switch(piece)
	{
	// SWTICH TO PROPER PIECES WHEN FIXED
	case ChessPieces::B_PAWN:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_PAWN);
		break;
	case ChessPieces::B_KNIGHT:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_KNIGHT);
		break;
	case ChessPieces::B_BISHOP:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_BISHOP);
		break;
	case ChessPieces::B_ROOK:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_ROOK);
		break;
	case ChessPieces::B_QUEEN:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_QUEEN);
		break;
	case ChessPieces::B_KING:
		*data = Sprites::getSpriteData(Sprites::spriteNames::WHITE_KING);
		break;
	case ChessPieces::W_PAWN:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_PAWN);
		break;
	case ChessPieces::W_KNIGHT:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_KNIGHT);
		break;
	case ChessPieces::W_BISHOP:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_BISHOP);
		break;
	case ChessPieces::W_ROOK:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_ROOK);
		break;
	case ChessPieces::W_QUEEN:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_QUEEN);
		break;
	case ChessPieces::W_KING:
		*data = Sprites::getSpriteData(Sprites::spriteNames::BLACK_KING);
		break;
	default:
		break;
	}
}

// Update chess pieces based on chess board.
void UpdateChessPieces()
{
	// Update board array.
	Chessboard.getBoardArray(boardArray);
	// Update objects and sprites.
	int z = 0;
	int piecesAlive = 0; // Count how many pieces alive so we can put the remaining pieces in the graveyard.
	Sprites::spriteData data;
	for(int row = 0; row < 8; row++)
	{
		for(int col = 0; col < 8; col++)
		{
			if(z >= chessPiecesCount) break; // already finished placing each piece.
			int index = row * 8 + col;
			int pieceNum = boardArray[index];
			chessPieces[z].render_Visible = true;
			GetChessPieceSpriteData(&data, ChessPieces::pieces(pieceNum));
			if(pieceNum == ChessPieces::NO_PIECE)
			{
				chessPieces[z].render_Visible = false;
				continue;
			}
			piecesAlive += 1;
			chessPieces[z].sprite_x = data.x;
			chessPieces[z].sprite_y = data.y;
			chessPieces[z].sprite_width = data.width;
			chessPieces[z].sprite_height = data.height;
			chessPieces[z].object_x = col*64;
			chessPieces[z].object_y = row*64;
			z++;
		}
	}
	// Draw graveyard pieces.
	z = piecesAlive-1;
	int deadWhitePieces = 0;
	int deadBlackPieces = 0;
	for(int i = 0; i < chessPiecesCount-piecesAlive; i++)
	{
		if(z >= chessPiecesCount) break; // already finished placing each piece.
		// Get piece in graveyard.
		ChessPieces::pieces graveyardPiece = Chessboard.graveyard[i];
		GetChessPieceSpriteData(&data, graveyardPiece);
		// Draw piece in graveyard.
		chessPieces[z].render_Visible = true;
		chessPieces[z].sprite_x = data.x;
		chessPieces[z].sprite_y = data.y;
		chessPieces[z].sprite_width = data.width;
		chessPieces[z].sprite_height = data.height;
		// MIGHT HAVE TO CHANGE THIS LINE IF ENUM CHANGES
		if(graveyardPiece == ChessPieces::B_PAWN
			|| graveyardPiece == ChessPieces::B_KING
			|| graveyardPiece == ChessPieces::B_QUEEN
			|| graveyardPiece == ChessPieces::B_KNIGHT
			|| graveyardPiece == ChessPieces::B_BISHOP
			|| graveyardPiece == ChessPieces::B_ROOK )
		{
			deadBlackPieces++;
			if(deadBlackPieces <= 8){
				chessPieces[z].object_x = (deadBlackPieces-1)*64;
				chessPieces[z].object_y = 8*64;
			}else{
				chessPieces[z].object_x = (deadBlackPieces-9)*64;
				chessPieces[z].object_y = 9*64;
			}
		}else{
			deadWhitePieces++;
			if(deadWhitePieces <= 8){
				chessPieces[z].object_x = (8-deadWhitePieces)*64;
				chessPieces[z].object_y = -64;
			}else{
				chessPieces[z].object_x = (16-deadWhitePieces)*64;
				chessPieces[z].object_y = -64*2;
			}
		}
		z++;
	}
}



//
//
//
// Player input functions
//
//
//
bool invertJoystick = false;
// Poll joystick, convert results to inputs.
void JoystickControlPoll()
{
	JSTK2_Position position;
	JSTK2_DataPacket rawdata;
	//
	// CURSOR
	//
	// Get joystick x and y coordinate values
	position = JSTK2_getPosition(&joystick);
	// Get button states
	rawdata = JSTK2_getDataPacket(&joystick);
	int joystick_x = position.XData - JOYSTICK_REST_VALUE;
	int joystick_y = position.YData - JOYSTICK_REST_VALUE;
	// Update cursor.
	// Update screen space position.
	cursor_object.ScreenSpaceX += (float)joystick_x/JOYSTICK_REST_VALUE * cursorSpeed * (float)*deltaTime/1000;
	cursor_object.ScreenSpaceY -= (float)joystick_y/JOYSTICK_REST_VALUE * cursorSpeed * (float)*deltaTime/1000;;
	if(cursor_object.ScreenSpaceX < 0) cursor_object.ScreenSpaceX = 0;
	if(cursor_object.ScreenSpaceX > VGA_WIDTH) cursor_object.ScreenSpaceX = VGA_WIDTH;
	if(cursor_object.ScreenSpaceY < 0) cursor_object.ScreenSpaceY = 0;
	if(cursor_object.ScreenSpaceY > VGA_HEIGHT) cursor_object.ScreenSpaceY = VGA_HEIGHT;
	// animation.
	cursorDisplayPos.X = (cursor_object.ScreenSpaceX-cursorDisplayPos.X)/2+cursorDisplayPos.X;
	cursorDisplayPos.Y = (cursor_object.ScreenSpaceY-cursorDisplayPos.Y)/2+cursorDisplayPos.Y;
	cursor_object.object_x = cursorDisplayPos.X - myCamera->X;
	cursor_object.object_y = cursorDisplayPos.Y - myCamera->Y;
	// Update world space position.
	cursor_object.X = cursor_object.ScreenSpaceX - myCamera->X;
	cursor_object.Y = cursor_object.ScreenSpaceY - myCamera->Y;
	//
	// BUTTONS
	//
	// Selector position from cursor.
	vec2 selectorPosNew;
	selectorPosNew.X = cursor_object.X;
	selectorPosNew.Y = cursor_object.Y;
	if(selectorPosNew.X < 0) selectorPosNew.X = 0;
	if(selectorPosNew.X > 511) selectorPosNew.X = 511;
	if(selectorPosNew.Y < 0) selectorPosNew.Y = 0;
	if(selectorPosNew.Y > 511) selectorPosNew.Y = 511;
	selectorCurrentPos.X = (int)(selectorPosNew.X/64);
	selectorCurrentPos.Y = (int)(selectorPosNew.Y/64);
	selector.object_x = selectorCurrentPos.X*64;
	selector.object_y = selectorCurrentPos.Y*64;
	// activate selector.
	if(joystick_button_down == false)
	{
		if(rawdata.Trigger != 0)
		{
			joystick_button_cycles_since_released = 0;
			joystick_button_down = true;
			Sprites::spriteData data;
			data = Sprites::getSpriteData(Sprites::spriteNames::CURSOR_INDEX_FINGER_CLOSED);
			cursor_object.sprite_x = data.x;
			cursor_object.sprite_y = data.y;
			cursor_object.sprite_width = data.width;
			cursor_object.sprite_height = data.height;
			bool checkBtnClick = checkClick(&cursor_object);
			if(checkBtnClick) return;
		}
	}else{
		if(rawdata.Trigger == 0)
		{
			if(joystick_button_cycles_since_released < GAME_CYCLES_PER_SECOND/60){
				joystick_button_cycles_since_released += 1;
			}else{
				checkClickUp(&cursor_object);
				joystick_button_down = false;
				Sprites::spriteData data;
				data = Sprites::getSpriteData(Sprites::spriteNames::CURSOR);
				cursor_object.sprite_x = data.x;
				cursor_object.sprite_y = data.y;
				cursor_object.sprite_width = data.width;
				cursor_object.sprite_height = data.height;
			}
		}
	}
	// Extra button for testing.
	if(joystick_top_button_down == false)
	{
		if(rawdata.Jstk != 0)
		{
			joystick_top_button_cycles_since_released = 0;
			joystick_top_button_down = true;
			if(invertJoystick)
			{
				invertJoystick = false;
				JSTK2_setInversion(&joystick, 1, 0);
			}else{
				invertJoystick = true;
				JSTK2_setInversion(&joystick, 0, 1);
			}
		}
	}else{
		if(rawdata.Jstk == 0)
		{
			if(joystick_top_button_cycles_since_released < GAME_CYCLES_PER_SECOND/60){
				joystick_top_button_cycles_since_released += 1;
			}else{
				joystick_top_button_down = false;
			}
		}
	}
	// Set led from btns and axis
	if (rawdata.Jstk != 0 || rawdata.Trigger != 0)
	{
		JSTK2_setLedRGB(&joystick, 0, 255, 0);
	} else {
		JSTK2_setLedRGB(&joystick, position.XData, 0, position.YData);
	}
}

//
//
//
// Button Function Definitions
//
//
//
// RESET BUTTON
void Reset_Game_Button::onClick()
{
	ResetGame();
}

//
// PAWN PROMOTION MENU
//
void Pawn_Promotion_Menu::onClick()
{
	// Select piece to replace.
	int xSelect = (cursor_object.X - this->object_x)/64; // Turn 1 button into 4 buttons by getting cursor x position into 4 bins.
	int pieceToChangeTo = 0;
	if(this->isWhite)
	{
		switch(xSelect)
		{
		case 0:
			pieceToChangeTo = ChessPieces::W_KNIGHT;
			break;
		case 1:
			pieceToChangeTo = ChessPieces::W_BISHOP;
			break;
		case 2:
			pieceToChangeTo = ChessPieces::W_ROOK;
			break;
		case 3:
			pieceToChangeTo = ChessPieces::W_QUEEN;
			break;
		default:
			pieceToChangeTo = ChessPieces::W_PAWN;
			break;
		}
	}else{
		switch(xSelect)
		{
		case 0:
			pieceToChangeTo = ChessPieces::B_KNIGHT;
			break;
		case 1:
			pieceToChangeTo = ChessPieces::B_BISHOP;
			break;
		case 2:
			pieceToChangeTo = ChessPieces::B_ROOK;
			break;
		case 3:
			pieceToChangeTo = ChessPieces::B_QUEEN;
			break;
		default:
			pieceToChangeTo = ChessPieces::B_PAWN;
			break;
		}
	}
	// Replace piece.
	Chessboard.setPiece(this->Row, this->Col, pieceToChangeTo);
	this->CloseMenu();
	UpdateChessPieces();
}

//
// CHESS PIECE
//
void ChessPiece::onClick()
{
	// Pick up logic.
	this->pickupOffset.X = cursor_object.X - this->object_x;
	this->pickupOffset.Y =  cursor_object.Y -  this->object_y;
	this->followCursor = true;
	// Selector logic.
	selectorStartPos.X = selectorCurrentPos.X;
	selectorStartPos.Y = selectorCurrentPos.Y;
}

void ChessPiece::onClickUp()
{
	// Place logic.
	this->followCursor = false;
	// Select & chess logic.
	selectorFinishPos.X = selectorCurrentPos.X;
	selectorFinishPos.Y = selectorCurrentPos.Y;
	Chessboard.selectPiece(selectorStartPos.Y , selectorStartPos.X );
	moveRes moveResult = Chessboard.makeMove(selectorStartPos.Y , selectorStartPos.X , selectorFinishPos.Y, selectorFinishPos.X);
	UpdateChessPieces();
	// move result.
	if(moveResult.pawnPromote)
	{
		pawnPromotionMenu.Col = selectorFinishPos.X;
		pawnPromotionMenu.Row = selectorFinishPos.Y;
		pawnPromotionMenu.isWhite = Chessboard.getPieceColor(pawnPromotionMenu.Row, pawnPromotionMenu.Col);
		pawnPromotionMenu.OpenMenu();
	}
	// Start game on first move.
	if(moveResult.moveGood && GAME_STARTED_FLG == false)
	{
		StartGame();
	}
}

void ChessPiece::Update()
{
	if(this->followCursor == true)
	{
		this->object_x = cursor_object.X - this->pickupOffset.X;
		this->object_y = cursor_object.Y - this->pickupOffset.Y;
	}
}

//
// COIN
//
void Coin::onClick()
{
	// Pick up logic.
	this->pickupOffset.X = cursor_object.X - this->object_x;
	this->pickupOffset.Y =  cursor_object.Y -  this->object_y;
	this->followCursor = true;
	return;
}

void Coin::onClickUp()
{
	this->followCursor = false;
	// Spin on release.
	if(this->isSpinning == false && this->checkClick(&cursor_object))
	{
		this->spins = 0;
		this->timePassed = 0.0f;
		this->isSpinning = true;
	}
	return;
}

void Coin::Update()
{
	if(this->followCursor == true)
	{
		this->object_x = cursor_object.X - this->pickupOffset.X;
		this->object_y = cursor_object.Y - this->pickupOffset.Y;
	}
	// Spin animation.
	if(this->isSpinning)
	{
		if(this->timePassed > this->timeBetweenFrames)
		{
			this->timeBetweenFrames = this->spins * 0.02f;
			this->timePassed = 0.0f;
			// Calc sprite.
			if(this->currentSprite < 8)
			{
				this->currentSprite += 1;
			}else{
				this->currentSprite = 1;
				this->spins += 1;
			}
			this->sprite_x = this->COIN_SPRITE_LEFT.x + 64*this->currentSprite;
			this->sprite_y = this->COIN_SPRITE_LEFT.y;
			this->sprite_width = this->COIN_SPRITE_LEFT.width;
			this->sprite_height = this->COIN_SPRITE_LEFT.height;
		}else{
			this->timePassed += (float)*deltaTime/1000;
		}
		if(this->spins > 3)
		{
			this->isSpinning = false;
			// Coin flip logic.
			Sprites::spriteData data;
			if (lfsrGetValue() < 0) {
				data = Sprites::getSpriteData(Sprites::spriteNames::COIN_TAILS);
			}
			else {
				data = Sprites::getSpriteData(Sprites::spriteNames::COIN_HEADS);
			}
			this->sprite_x = data.x;
			this->sprite_y = data.y;
			this->sprite_width = data.width;
			this->sprite_height = data.height;
		}
	}
	return;
}

