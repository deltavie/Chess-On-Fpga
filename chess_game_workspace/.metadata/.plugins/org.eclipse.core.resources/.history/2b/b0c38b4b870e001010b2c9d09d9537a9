#include "camera.h"
#include "deltaTime.h"
#include <cmath>

static Camera globalCamera;

void Camera::Update()
{
	float xDelta = this->moveToPos.X - this->X;
	float yDelta = this->moveToPos.Y - this->Y;
	this->X = (int)(this->X + xDelta/cameraTweenDivider);
	this->Y = (int)(this->Y + yDelta/cameraTweenDivider);
}

void Camera::MoveTo(int X, int Y)
{
	this->moveToPos.X = X;
	this->moveToPos.Y = Y;
}

Camera* getGlobalCamera()
{
	return &globalCamera;
}
