#include "button.h"

// BUTTON CLASS FUNCTIONS
// checks click, returns true if one button was clicked.
bool Button::checkClick(Cursor* cursor)
{
	// out of bounding box.
	if(cursor->X < this->object_x || cursor->X > this->object_x+SizeX || cursor->Y < this->object_y || cursor->Y > this->object_y+SizeY) return false;
	return true;
}

bool Button::checkHover(Cursor* cursor)
{
	return false;
}

void Button::onClick()
{
	return;
}

void Button::onClickUp()
{
	return;
}

// BUTTON FUNCTIONS.
list<Button*> buttons = {};

// Add buttons to list that is checked for click and hover.
void addButtonsToCheck(Button* obj)
{
	buttons.push_back(obj);
}

void removeAllButtonsFromCheck()
{
	buttons.clear();
}

// Check buttons in list for click. Returns if at least one button was clicked.
bool checkClick(Cursor* cursor)
{
	bool clicked = false;
	for(Button* obj : buttons)
	{
		if(obj->render_Visible == false) continue; // Skip invisible buttons.
		bool result = obj->checkClick(cursor);
		if(result == true)
		{
			obj->onClick();
			clicked = true;
		}
	}
	return clicked;
}

bool checkClickUp(Cursor* cursor)
{
	bool clicked = true;
	for(Button* obj : buttons)
	{
		if(obj->render_Visible == false) continue; // Skip invisible buttons.
		//bool result = obj->checkClick(cursor);
		//if(result == true)
		//{
			obj->onClickUp();
		//}
	}
	return clicked;
}
