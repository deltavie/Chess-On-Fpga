#ifndef object_h
#define object_h

class object
{
public:
	// Render information.
	bool render_Visible = true; // Is this visible.
	int render_zIndex = 0; // Higher means it is rendered on top.
	int render_x, render_y; // Render position.
	// Sprite information.
	int sprite_width, sprite_height; // Size of the sprite.
	int sprite_x, sprite_y; // Where in the sprite sheet the sprite is.
};

#endif
