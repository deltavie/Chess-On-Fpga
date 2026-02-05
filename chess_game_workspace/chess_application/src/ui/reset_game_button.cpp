#include "reset_game_button.h"

void Reset_Game_Button::Init()
{
	this->SizeX = 64;
	this->SizeY = 64;
	Sprites::spriteData data;
	data = Sprites::getSpriteData(Sprites::spriteNames::RESET_BUTTON);
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->object_x = 0;
	this->object_y = 0;
	this->render_zIndex = 3;
}
