#include "../button.h"
#include "../sprites.h"
#include "../camera.h"

#ifndef reset_game_button_h
#define reset_game_button_h

class Reset_Game_Button : public Button
{
public:
	void Init() override;
	void onClick() override;
};

#endif
