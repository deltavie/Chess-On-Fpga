#include "camera_left_right_buttons.h"

// LEFT BUTTON
void Camera_Left_Button::Init()
{
	this->SizeX = 32;
	this->SizeY = 64;
	Sprites::spriteData data;
	data = Sprites::getSpriteData(Sprites::spriteNames::LEFT_TRIANGLE_BUTTON);
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->object_x = 0;
	this->object_y = 0;
	this->render_zIndex = 3;
}

void Camera_Left_Button::onClick()
{
	Camera* cameraPtr = getGlobalCamera();
	cameraPtr->MoveTo(384*4, 256);
}

// RIGHT BUTTON
void Camera_Right_Button::Init()
{
	this->SizeX = 32;
	this->SizeY = 64;
	Sprites::spriteData data;
	data = Sprites::getSpriteData(Sprites::spriteNames::RIGHT_TRIANGLE_BUTTON);
	this->sprite_x = data.x;
	this->sprite_y = data.y;
	this->sprite_width = data.width;
	this->sprite_height = data.height;
	this->object_x = 0;
	this->object_y = 0;
	this->render_zIndex = 3;
}

void Camera_Right_Button::onClick()
{
	Camera* cameraPtr = getGlobalCamera();
	cameraPtr->MoveTo(384, 256);
}
