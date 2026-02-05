#include "sprites.h"

Sprites::spriteData Sprites::getSpriteData(Sprites::spriteNames spriteName)
{
	Sprites::spriteData data;
	switch(spriteName)
	{
	// Chess pieces.
	case Sprites::spriteNames::BLACK_PAWN:
		data.x = 64*3;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::BLACK_ROOK:
		data.x = 64*5;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::BLACK_KNIGHT:
		data.x = 64*2;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::BLACK_BISHOP:
		data.x = 64*0;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::BLACK_QUEEN:
		data.x = 64*4;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::BLACK_KING:
		data.x = 64*1;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_PAWN:
		data.x = 64*3;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_ROOK:
		data.x = 64*5;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_KNIGHT:
		data.x = 64*2;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_BISHOP:
		data.x = 64*0;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_QUEEN:
		data.x = 64*4;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_KING:
		data.x = 64*1;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	// Tiles.
	case Sprites::spriteNames::BLACK_TILE:
		data.x = 64*6;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::WHITE_TILE:
		data.x = 64*6;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	// UI.
	case Sprites::spriteNames::SELECTOR:
		data.x = 64*7;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::SELECTOR_START:
		data.x = 64*7;
		data.y = 64*1;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::CURSOR:
		data.x = 64*7;
		data.y = 64*2;
		data.width = 16;
		data.height = 16;
		break;
	case Sprites::spriteNames::CURSOR_INDEX_FINGER_OPEN:
		data.x = 64*7+16;
		data.y = 64*2;
		data.width = 16;
		data.height = 16;
		break;
	case Sprites::spriteNames::CURSOR_INDEX_FINGER_CLOSED:
		data.x = 64*7+32;
		data.y = 64*2;
		data.width = 16;
		data.height = 16;
		break;
	case Sprites::spriteNames::LEFT_TRIANGLE_BUTTON:
		data.x = 64*6+32;
		data.y = 64*2;
		data.width = 32;
		data.height = 64;
		break;
	case Sprites::spriteNames::RIGHT_TRIANGLE_BUTTON:
		data.x = 64*6;
		data.y = 64*2;
		data.width = 32;
		data.height = 64;
		break;
	case Sprites::spriteNames::SELECT_PIECE_WHITE:
		data.x = 64*8;
		data.y = 64*0;
		data.width = 64*4;
		data.height = 64+16;
		break;
	case Sprites::spriteNames::SELECT_PIECE_BLACK:
		data.x = 64*12;
		data.y = 64*0;
		data.width = 64*4;
		data.height = 64+16;
		break;
	case Sprites::spriteNames::RESET_BUTTON:
		data.x = 64*4;
		data.y = 64*2;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::COIN_TAILS:
		data.x = 64*0;
		data.y = 64*4;
		data.width = 64;
		data.height = 64;
		break;
	case Sprites::spriteNames::COIN_HEADS:
		data.x = 64*8;
		data.y = 64*4;
		data.width = 64;
		data.height = 64;
		break;
	default:
		data.x = 64*7;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	}
	return data;
}
