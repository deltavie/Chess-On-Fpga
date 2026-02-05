#include "objectUpdate.h"
#include <list>

list<object*> objectsToUpdate = {};

void addObjectToUpdate(object* obj)
{
	objectsToUpdate.push_back(obj);
}

void removeAllObjectsFromUpdate()
{
	objectsToUpdate.clear();
}

void updateObjects()
{
	for(object* obj : objectsToUpdate)
	{
		obj->Update();
	}
}
