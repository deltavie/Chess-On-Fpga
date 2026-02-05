#ifndef object_h
#define object_h

class object
{
public:
	// Render information.
	bool render_Visible = true; // Is this visible.
	int render_zIndex = 0; // Higher means it is rendered on top.
	int object_x, object_y; // Used to calculate render position based on camera position.
	// Sprite information.
	int sprite_width, sprite_height; // Size of the sprite.
	int sprite_x, sprite_y; // Where in the sprite sheet the sprite is.
	// Init.
	virtual void Init();
	// Update, generic that can be called by the engine.
	virtual void Update();
};

#endif
