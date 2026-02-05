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
		// CURSOR
		CURSOR,
		CURSOR_INDEX_FINGER_OPEN,
		CURSOR_INDEX_FINGER_CLOSED,
		// UI
		SELECTOR,
		SELECTOR_START,
		LEFT_TRIANGLE_BUTTON,
		RIGHT_TRIANGLE_BUTTON,
		SELECT_PIECE_WHITE,
		SELECT_PIECE_BLACK,
		RESET_BUTTON,
		// COIN
		COIN_TAILS,
		COIN_HEADS
	};

	struct spriteData {
		int x,y,width,height;
	};

	spriteData getSpriteData(spriteNames spriteName);
};

#endif
