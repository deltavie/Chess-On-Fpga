#include "render.h"
#include "vga.h"

list<object*> objectsToRender = {};

// Add an object to render list.
void addObjectToRender(object* obj)
{
	objectsToRender.push_back(obj);
}
// Empty render list.
void removeAllObjectsFromRender()
{
	objectsToRender.clear();
}

// Render objects.
void renderObjects(int* writeBuffer)
{
	// Sort render list by z index
	objectsToRender.sort([](const auto &f, const auto &s)
		{
			return f->render_zIndex < s->render_zIndex;
		}
	);
	StorageBuffers buffer = BUFFER_1;
	int* storageBuffer = VGA_GetStorageBuffer(buffer);
	int bufferSize = VGA_GetBufferSize();
	// Cleanup buffer.
	for(int y=0; y<VGA_HEIGHT; y++)
	{
		for(int x=0; x<VGA_WIDTH; x++)
		{
			writeBuffer[y*VGA_WIDTH + x] = 0;
		}
	}
	// render objects by writing to vga buffer
	for(object* obj : objectsToRender){
		if(obj->render_Visible == false) continue;
		// Setup.
		int readX, readY;
		int sizeX, sizeY;
		int writeX, writeY;
		// Get positions.
		readX = obj->sprite_x;
		readY = obj->sprite_y;
		sizeX = obj->sprite_width;
		sizeY = obj->sprite_height;
		writeX = obj->render_x;
		writeY = obj->render_y;
		// Copy from storage buffer to back buffer.
		for(int yIter = 0; yIter < sizeY; yIter++){
			for(int xIter = 0; xIter < sizeX; xIter++){
				int readPixelY = readY+yIter;
				int readPixelX = readX+xIter;
				int readPixel = storageBuffer[readPixelY*VGA_WIDTH+readPixelX];
				// Skip black pixels.
				if(readPixel == 0) continue;
				int writePixelY = writeY+yIter;
				int writePixelX = writeX+xIter;
				int writeIndex = writePixelY*VGA_WIDTH+writePixelX;
				if(writeIndex > 0 && writeIndex < bufferSize)
				{
					writeBuffer[writeIndex] = readPixel;
				}
			}
		}
	}
}
