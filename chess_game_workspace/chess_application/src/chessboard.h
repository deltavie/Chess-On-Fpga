#ifndef chessboard_h
#define chessboard_h

#include <stdint.h>
#include <list>
#include <vector>

/*********************************************************************

HEADER FILE CONTAINING CHESSBOARD OBJECT METHOD DECLARATION

**********************************************************************/

typedef uint64_t bitboard;

#define EMPTY 0
#define PAWN 1
#define KNIGHT 2
#define BISHOP 3
#define ROOK 4
#define QUEEN 5
#define KING 6

namespace ChessPieces
{
    enum pieces {
        NO_PIECE,
        W_PAWN,
        W_KNIGHT,
        W_BISHOP,
        W_ROOK,
        W_QUEEN,
        W_KING,
        B_PAWN,
        B_KNIGHT,
        B_BISHOP,
        B_ROOK,
        B_QUEEN,
        B_KING
    };
};

const uint8_t WHITE_KINGSIDE = 0x08;    
const uint8_t WHITE_QUEENSIDE = 0x04; 
const uint8_t BLACK_KINGSIDE = 0x02;   
const uint8_t BLACK_QUEENSIDE = 0x01;

struct moveRes {
    bool moveGood;
    bool pawnPromote;
    bool inCheck;
};

class chessboard {
    public:
        // piece bitboards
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

        // game state management variables
        bool whitetoMove;
        bitboard selectedpiece;
        bitboard validmoves;
        uint8_t castle;
        bool inCheck;
        std::vector<ChessPieces::pieces> graveyard;
        int enPassantCol;
        bool enPassantAble;

        // constructors
        chessboard();
        chessboard(const chessboard &c);
        chessboard& operator=(const chessboard& c);

        // gameplay
        void init(); // init board
        void updateCombinedBitboards(); // combined bitboard
        bitboard genMoves(int row, int col); // generate legal moves based on input square 
        bitboard genAllMoves(int row, int col); // generate all moves based on input square
        moveRes makeMove(int row_src, int col_src, int row_dest, int col_dest); //make move from src pos to dest pos
        bool selectPiece(int row, int col); // select piece at row,col
        bool isCheck(bool whiteKing); // check if in check
        bool isCheckmate(); // check if checkmate
        void setPiece(int row, int col, int pieceType); // place pieceType at row,col 
        bool isOccupied(int row, int col); // return if a piece is occupying the given row,col
        int getPieceType(int row, int col); // getter for piece type (int)
        bool getPieceColor(int row, int col); //getter for piece color (bool)
        void getBoardArray(int boardArr[64]); // returns a board array containing integers for various piecetypes, represents the current bitboard game state
        bool testMove(int piece_row, int piece_col, int move_row, int move_col); // checks if a move piece_row/col to move_row/col will leave the players king in check 
        void printBoard(); // helper funct to print contents of bitboard to terminal, primary used for testing
        void addToGraveyard(ChessPieces::pieces piece); // adds piece enum value to graveyard 
        void clearGraveyard(); // clears graveyard

};

    // bitboard functions
    bitboard sqToBB(int row, int col); // square indexing to bitboard position
    void bbToSq(bitboard b, int& row, int& col); // bitboard position to square indexing
    int getLSBIndex(bitboard b); // helper function for bbToSQ
    bitboard popLSB(bitboard& b); // pops LSB of a bitboard, used for iteration

class object;

#endif


