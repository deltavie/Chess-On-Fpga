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
	default:
		data.x = 64*7;
		data.y = 64*0;
		data.width = 64;
		data.height = 64;
		break;
	}
	return data;
}
