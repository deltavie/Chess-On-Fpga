#include "object.h"
#include "camera.h"
#include <list>

using namespace std;

#ifndef render_h
#define render_h

// Update render lists.
void addObjectToRender(object* obj);
void removeAllObjectsFromRender();

// Render objects.
void renderObjects(Camera* camera);

#endif
