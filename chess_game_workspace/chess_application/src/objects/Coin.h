#include "../button.h"
#include "../vec2.h"
#include "../sprites.h"

#ifndef Coin_h
#define Coin_h

class Coin : public Button
{
public:
	// Pickup logic.
	vec2 pickupOffset;
	bool followCursor = false;
	// Spin logic.
	Sprites::spriteData COIN_SPRITE_LEFT = Sprites::getSpriteData(Sprites::spriteNames::COIN_TAILS);
	float timeBetweenFrames = 0.05f;
	float timePassed = 0.0f;
	bool isSpinning = false;
	int spins = 0;
	int currentSprite = 0;
	// Overrides.
	void Init() override;
	void onClick() override;
	void onClickUp() override;
	void Update() override;
};

#endif
