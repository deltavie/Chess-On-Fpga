#include "object.h"
#include <list>

using namespace std;

#ifndef objectUpdate_h
#define objectUpdate_h

// Update update lists.
void addObjectToUpdate(object* obj);
void removeAllObjectsFromUpdate();

// Call update functions
void updateObjects();

#endif
