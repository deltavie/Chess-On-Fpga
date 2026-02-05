#include "render.h"
#include "vga.h"

list<object*> objectsToRender = {};

// storage buffers.
int* storageBuffer = VGA_GetBuffer(STR_BUFFER_1);
int bufferSize = VGA_GetBufferSize();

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
void renderObjects(Camera* camera)
{
	// Get available buffer.
	VGA_Buffers canUseBuffer = VGA_GetAvailableBuffer();
	if(canUseBuffer == NO_BUFFER) return;
	int* writeBuffer = VGA_GetBuffer(canUseBuffer);
	// Lock buffer for use.
	VGA_SetWriteCompleteFlag(canUseBuffer, false);
	// Sort render list by z index
	objectsToRender.sort([](const auto &f, const auto &s)
		{
			return f->render_zIndex < s->render_zIndex;
		}
	);
	// Cleanup buffer. Assuming buffer we receive from VGA is CLEAN!!!
	// render objects by writing to buffer
	// declare variables for use:
	int readX, readY; // storage buffer top left corner read position
	int sizeX, sizeY; // sprite size
	int writeX, writeY; // display buffer top left corner write position
	int readPixelX, readPixelY, readPixel; // storage buffer read pixel location
	int writePixelX, writePixelY, writeIndex; // display buffer write pixel location.
	for(object* obj : objectsToRender)
	{
		if(obj->render_Visible == false) continue; // Skip invisible objects.
		// Get positions.
		readX = obj->sprite_x;
		readY = obj->sprite_y;
		sizeX = obj->sprite_width;
		sizeY = obj->sprite_height;
		writeX = camera->X + obj->object_x;
		writeY = camera->Y + obj->object_y;
		// Skip objects that start out of bounds.
		if(writeX > VGA_WIDTH) continue;
		if(writeY > VGA_HEIGHT) continue;
		// Copy from storage buffer to back buffer.
		// Reduce image quality to improve performance.
		for(int yIter = 0; yIter < sizeY; yIter++)
		{
			for(int xIter = 0; xIter < sizeX; xIter++)
			{
				// Check if pixel in is black skip otherwise saves computation.
				readPixelY = readY+yIter;
				readPixelX = readX+xIter;
				readPixel = storageBuffer[readPixelY*VGA_WIDTH+readPixelX];
				// Skip black pixels.
				if(readPixel == 0) continue;
				// Perform write calculations only if not transparent.
				writePixelY = writeY+yIter;
				writePixelX = writeX+xIter;
				if(writePixelX <= 0 || writePixelX >= VGA_WIDTH) continue; // Skip if out of x range.
				if(writePixelY <= 0 || writePixelY >= VGA_HEIGHT) continue; // skip if out of y range.
				writeIndex = writePixelY*VGA_WIDTH+writePixelX;
				writeBuffer[writeIndex] = readPixel;
				if(writePixelX+1 < VGA_WIDTH)
				{
					writeBuffer[writeIndex+1] = storageBuffer[readPixelY*VGA_WIDTH+readPixelX+1];
					writeBuffer[writeIndex+VGA_WIDTH] = storageBuffer[readPixelY*VGA_WIDTH+readPixelX+VGA_WIDTH];
					writeBuffer[writeIndex+1+VGA_WIDTH] = storageBuffer[readPixelY*VGA_WIDTH+readPixelX+VGA_WIDTH+1];
				}
				xIter++;
			}
		yIter++;
		}
	}
	// Set read complete to false.
	VGA_SetReadCompleteFlag(canUseBuffer, false);
	// Unlock buffer.
	VGA_SetWriteCompleteFlag(canUseBuffer, true);
}
