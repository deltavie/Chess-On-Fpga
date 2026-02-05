#include "cursor.h"
#include "object.h"
#include <list>

using namespace std;

#ifndef button_h
#define button_h

class Button : public object
{
public:
	// Button size.
	int SizeX, SizeY;
	// Button activation functions.
	bool checkClick(Cursor* cursor);
	bool checkHover(Cursor* cursor);
	// Button logic goes here.
	virtual void onClick();
	virtual void onClickUp();
};

// Add buttons to list that is checked for click and hover.
void addButtonsToCheck(Button* obj);
void removeAllButtonsFromCheck();
// Check buttons in list for click.
bool checkClick(Cursor* cursor);
bool checkClickUp(Cursor* cursor);

#endif
