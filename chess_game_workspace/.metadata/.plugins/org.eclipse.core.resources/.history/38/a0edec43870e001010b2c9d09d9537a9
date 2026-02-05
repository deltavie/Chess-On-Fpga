#include "object.h"
#include "vec2.h"

#ifndef camera_h
#define camera_h

class Camera : public object
{
public:
	// Variables.
	int X, Y;
	vec2 moveToPos;
	int cameraTweenDivider = 2;
	// Functions.
	void Update() override;
	void MoveTo(int X, int Y);
};

// Get main camera.
Camera* getGlobalCamera();
#endif
