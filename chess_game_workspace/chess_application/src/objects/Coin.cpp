#include "Coin.h"
#include "../sprites.h"

void Coin::Init()
{
	this->SizeX = 64;
	this->SizeY = 64;
	Sprites::spriteData data;
	data = Sprites::getSpriteData(Sprites::spriteNames::COIN_TAILS);
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->render_Visible = true;
	this->render_zIndex = 25;
}
