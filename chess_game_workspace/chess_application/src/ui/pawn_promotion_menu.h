#include "../button.h"
#include "../object.h"
#include "../sprites.h"

#ifndef pawn_promotion_menu_h
#define pawn_promotion_menu_h

class Pawn_Promotion_Menu : public Button
{
public:
	// Promotion information;
	int Col;
	int Row;
	bool isWhite; // 1 white 0 black
	// Overrides
	void Init() override;
	void onClick() override;
	// Functions.
	void OpenMenu();
	void CloseMenu();
};

#endif
