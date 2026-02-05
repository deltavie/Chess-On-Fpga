#ifndef sprites_h
#define sprites_h

namespace Sprites
{
	enum spriteNames {
		// Chess pieces.
		BLACK_PAWN,
		BLACK_ROOK,
		BLACK_KNIGHT,
		BLACK_BISHOP,
		BLACK_QUEEN,
		BLACK_KING,
		WHITE_PAWN,
		WHITE_ROOK,
		WHITE_KNIGHT,
		WHITE_BISHOP,
		WHITE_QUEEN,
		WHITE_KING,
		// Chess board
		BLACK_TILE,
		WHITE_TILE,
		// UI
		SELECTOR,
		SELECTOR_START
	};

	struct spriteData {
		int x,y,width,height;
	};

	spriteData getSpriteData(spriteNames spriteName);
};

#endif
