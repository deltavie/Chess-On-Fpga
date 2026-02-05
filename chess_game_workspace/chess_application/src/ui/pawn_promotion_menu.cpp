#include "pawn_promotion_menu.h"

void Pawn_Promotion_Menu::Init()
{
	this->SizeX = 64*4;
	this->SizeY = 64;
	Sprites::spriteData data;
	data = Sprites::getSpriteData(Sprites::spriteNames::SELECT_PIECE_WHITE);
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->object_x = 0;
	this->object_y = 0;
	this->render_Visible = false;
	this->render_zIndex = 20;
}

void Pawn_Promotion_Menu::OpenMenu()
{
	int xLeft = Col*64-64-32;
	int yTop = Row*64-64;
	Sprites::spriteData data;
	// Get menu based on color.
	if(isWhite)
	{
		data = Sprites::getSpriteData(Sprites::spriteNames::SELECT_PIECE_WHITE);
	}else{
		data = Sprites::getSpriteData(Sprites::spriteNames::SELECT_PIECE_BLACK);
	}
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->object_x = xLeft;
	this->object_y = yTop;
	this->render_Visible = true;
}

void Pawn_Promotion_Menu::CloseMenu()
{
	this->render_Visible = false;
}


