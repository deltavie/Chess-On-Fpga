#include "../button.h"
#include "../vec2.h"

#ifndef ChessPiece_h
#define ChessPiece_h

class ChessPiece : public Button
{
public:
	vec2 pickupOffset;
	bool followCursor = false;
	// Overrides.
	void Init() override;
	void onClick() override;
	void onClickUp() override;
	void Update() override;
};

#endif
