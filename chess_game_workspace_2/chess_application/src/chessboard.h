#ifndef chessboard_h
#define chessboard_h

#include <stdint.h>
#include <list>

typedef uint64_t bitboard;

#define EMPTY 0
#define PAWN 1
#define KNIGHT 2
#define BISHOP 3
#define ROOK 4
#define QUEEN 5
#define KING 6

#define WHITE true
#define BLACK false

const uint8_t WHITE_KINGSIDE = 0x08;   // 1000
const uint8_t WHITE_QUEENSIDE = 0x04;  // 0100
const uint8_t BLACK_KINGSIDE = 0x02;   // 0010
const uint8_t BLACK_QUEENSIDE = 0x01;  // 0001

class chessboard {
    public:
        bitboard whitePawns;
        bitboard whiteKnights;
        bitboard whiteBishops;
        bitboard whiteRooks;
        bitboard whiteQueens;
        bitboard whiteKing;
        
        bitboard blackPawns;
        bitboard blackKnights;
        bitboard blackBishops;
        bitboard blackRooks;
        bitboard blackQueens;
        bitboard blackKing;
        
        bitboard whitePieces;
        bitboard blackPieces;
        bitboard allPieces;

        // game state management 
        bool whitetoMove;
        bitboard selectedpiece;
        bitboard validmoves;
        uint8_t castle;

        // constructor
        chessboard();

        // gameplay
        void init(); // init board
        void updateCombinedBitboards(); // combined bitboard
        bitboard genMoves(int row, int col); //gen moves for a piece at position
        bool makeMove(int row_src, int col_src, int row_dest, int col_dest); //make move from src pos to dest pos
        bool selectPiece(int row, int col);
        void deselect();
        bool isCheck(bool whiteKing); // check if in check
        bool isCheckmate(); // check if checkmate -> game over

        bool isMoveValid(int row, int col);
        bool isOccupied(int row, int col);
        bool isSelected(int row, int col);
        int getPieceType(int row, int col); // getter for piece type (int)
        bool getPieceColor(int row, int col); //getter for piece color (bool)
        void printBoard(chessboard* board);
        void getBoardArray(int boardArr[64]);
        bool testMove(int piece_row, int piece_col, int move_row, int move_col);
        bitboard getPieceBitboard(int pieceType, bool isWhite);
        bitboard getAllPieces() const { return allPieces; }
        bitboard getWhitePieces() const { return whitePieces; }
        bitboard getBlackPieces() const { return blackPieces; }
        bitboard getSelectedPiece() const { return selectedpiece; }
        bitboard getValidMoves() const { return validmoves; }
        void checkGameOver();
        bool canMove();

        void printBoard();
};

    // bitboard functions
    bitboard sqToBB(int row, int col); // square indexing to bitboard position
    void bbToSq(bitboard b, int& row, int& col); // vice versa
    int getLSBIndex(bitboard b); // helps find piece position and move generation
    bitboard popLSB(bitboard& b);

class object;

#endif