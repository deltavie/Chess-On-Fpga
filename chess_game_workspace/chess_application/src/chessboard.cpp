#include "chessboard.h"
#include <stdlib.h>
#include <stdio.h>
#include <iostream>
//#include "xil_printf.h"

/*********************************************************************

IMPLEMENTATION FILE CONTAINING CHESSBOARD OBJECT METHOD IMPLEMENTATION

**********************************************************************/

using namespace std;

/*
    default constructor
*/
chessboard::chessboard() {
    init();
    clearGraveyard();
}


/*
    copy constructor based on input chessboard
*/
chessboard::chessboard(const chessboard &c) {
    this->whitePawns = c.whitePawns;
    this->whiteKnights = c.whiteKnights;
    this->whiteBishops = c.whiteBishops;
    this->whiteRooks = c.whiteRooks;
    this->whiteQueens = c.whiteQueens;
    this->whiteKing = c.whiteKing;
    this->blackPawns = c.blackPawns;
    this->blackKnights = c.blackKnights;
    this->blackBishops = c.blackBishops;
    this->blackRooks = c.blackRooks;
    this->blackQueens = c.blackQueens;
    this->blackKing = c.blackKing;
    this->whitePieces = c.whitePieces;
    this->blackPieces = c.blackPieces;
    this->allPieces = c.allPieces;
    this->whitetoMove = c.whitetoMove;
    this->selectedpiece = c.selectedpiece;
    this->validmoves = c.validmoves;
    this->castle = c.castle;
    this->inCheck = c.inCheck;
}

/*
    equal operator, essentially a copy constructor using the = operator
*/
chessboard& chessboard::operator=(const chessboard& c) {
    if (this != &c) {
        this->whitePawns = c.whitePawns;
        this->whiteKnights = c.whiteKnights;
        this->whiteBishops = c.whiteBishops;
        this->whiteRooks = c.whiteRooks;
        this->whiteQueens = c.whiteQueens;
        this->whiteKing = c.whiteKing;
        this->blackPawns = c.blackPawns;
        this->blackKnights = c.blackKnights;
        this->blackBishops = c.blackBishops;
        this->blackRooks = c.blackRooks;
        this->blackQueens = c.blackQueens;
        this->blackKing = c.blackKing;
        this->whitePieces = c.whitePieces;
        this->blackPieces = c.blackPieces;
        this->allPieces = c.allPieces;
        this->whitetoMove = c.whitetoMove;
        this->selectedpiece = c.selectedpiece;
        this->validmoves = c.validmoves;
        this->castle = c.castle;
        this->inCheck = c.inCheck;
    }
    return *this;
}

/*
    Chessboard initialization function:
        sets piece bitboards
        sets gamestate variables
        clears graveyard
*/
void chessboard::init() {
    whitePawns   = 0x000000000000FF00ULL;
    whiteKnights = 0x0000000000000042ULL;  
    whiteBishops = 0x0000000000000024ULL;  
    whiteRooks   = 0x0000000000000081ULL;  
    whiteQueens  = 0x0000000000000008ULL;  
    whiteKing    = 0x0000000000000010ULL; 
    
    blackPawns   = 0x00FF000000000000ULL;  
    blackKnights = 0x4200000000000000ULL;  
    blackBishops = 0x2400000000000000ULL; 
    blackRooks   = 0x8100000000000000ULL;  
    blackQueens  = 0x0800000000000000ULL;  
    blackKing    = 0x1000000000000000ULL;  

    updateCombinedBitboards();

    whitetoMove = true;
    inCheck = false;
    selectedpiece = 0;
    validmoves = 0;
    enPassantAble = false;
    enPassantCol = -1;
    castle = WHITE_KINGSIDE | WHITE_QUEENSIDE | BLACK_KINGSIDE | BLACK_QUEENSIDE;

    clearGraveyard();
}

/*

    Updates combined bitboards:
        Creates higher order bitboards by or'ing lower order ones

*/
void chessboard::updateCombinedBitboards() {
    whitePieces = whitePawns | whiteKnights | whiteBishops | whiteRooks | whiteQueens | whiteKing;

    blackPieces = blackPawns | blackKnights | blackBishops | blackRooks | blackQueens | blackKing;

    allPieces = whitePieces | blackPieces;
}

/*

    Converts a board square place at row,col to a bitboard by shifting the bit

*/
bitboard sqToBB(int row, int col) {
    return 1ULL << (row*8 + col);
}

/*

    converts bitboard position to row,col position and sets the input row,col reference variables

*/
void bbToSq(bitboard b, int& row, int& col) {
    int square = getLSBIndex(b);
    row = square / 8;
    col = square % 8;
}

/*

    Uses GCC provided function to count trailing 0's of a bitboard to get index of LSB

*/
int getLSBIndex(bitboard b) {
    if (b == 0) {
        return -1;
    }
    return __builtin_ctzll(b);
}


/*

    Returns bitboard containing just LSB

*/
bitboard popLSB(bitboard& b) {
    bitboard lsb = b & -b;
    b &= b - 1;
    return lsb;
}

/*

    Returns piece type at row,col, independant of colour

*/
int chessboard::getPieceType(int row, int col) {
    bitboard square = sqToBB(row, col);
    
    if (whitePawns & square) return PAWN;
    if (blackPawns & square) return PAWN;
    
    if (whiteKnights & square) return KNIGHT;
    if (blackKnights & square) return KNIGHT;
    
    if (whiteBishops & square) return BISHOP;
    if (blackBishops & square) return BISHOP;
    
    if (whiteRooks & square) return ROOK;
    if (blackRooks & square) return ROOK;
    
    if (whiteQueens & square) return QUEEN;
    if (blackQueens & square) return QUEEN;
    
    if (whiteKing & square) return KING;
    if (blackKing & square) return KING;
    
    return EMPTY;
}

/*

    Get the piece color at a specific position, 0 or 1 identifies black & white 

*/
bool chessboard::getPieceColor(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (whitePieces & square) == 0;
}

/*

    Checks if a piece is occupying the location at row,col

*/
bool chessboard::isOccupied(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (allPieces & square) != 0;
}

/*

    Selects a piece at the specified row,col
        checks if there is a piece there
        checks if it's correct players piece
        stores selectedpiece
        generate moves

*/
bool chessboard::selectPiece(int row, int col) {
    bitboard square = sqToBB(row, col);
    if (!(allPieces & square)) {
        return false;
    }
    bool isWhite = getPieceColor(row, col);
    
    if ((whitetoMove && isWhite) || (!whitetoMove && !isWhite)) {
        selectedpiece = square;
        validmoves = genMoves(row, col);
        return true;
    }
    
    return false;
}

/*

    Generates all legal moves for a piece at postion row,col
        returns a bitboard with bits at valid move locations
        filter through testMove funct which checks if piece leaves own king in check
        only includes valid moves that pass this test

*/
bitboard chessboard::genMoves(int row, int col) {
    bitboard allMoves = genAllMoves(row, col);
    bitboard legalMoves = 0;
    bitboard tempMoves = allMoves;
    
    while (tempMoves) {
        bitboard move = popLSB(tempMoves);
        int moveRow, moveCol;
        bbToSq(move, moveRow, moveCol);
        if (testMove(row, col, moveRow, moveCol)) {
            legalMoves |= move;
        }
    }
    
    return legalMoves;
}

/*

    Generates all possible moves for a piece at a location:
        returns bitboard with bits set for valid move options
        different move pattersn for different pieces:
            pawn: single/double push, diagonal captures, en passent captures
            knights: L shape jump in pre-set directions
            Bishop: diagonal movement in 4 directions until blocked
            Rook: straight movement in 4 directions until blocked
            Queen: combined rook & bishop movement
            King: one square in any diretion + castling

*/
bitboard chessboard::genAllMoves(int row, int col) {
    bitboard piece = sqToBB(row, col);
    bitboard moves = 0;
    bool isWhite = getPieceColor(row, col);
    int pieceType = getPieceType(row, col);
    switch (pieceType) {
        case PAWN:
            if (isWhite) {
                if (row > 0) {
                    bitboard singlePush = (piece >> 8) & ~allPieces;
                    moves |= singlePush;
                    if (row == 6 && singlePush) {
                        bitboard doublePush = (singlePush >> 8) & ~allPieces;
                        moves |= doublePush;
                    }
                }
                bitboard enemyPieces = whitePieces;
                
                if (row > 0 && col > 0) {
                    bitboard captureLeft = (piece >> 9) & enemyPieces;
                    moves |= captureLeft;
                }
                if (row > 0 && col < 7) {
                    bitboard captureRight = (piece >> 7) & enemyPieces;
                    moves |= captureRight;
                }
                if (row == 3 && enPassantAble) {
                    if (col > 0 && enPassantCol == col - 1) {
                        moves |= sqToBB(2, col - 1);
                    }
                    if (col < 7 && enPassantCol == col + 1) {
                        moves |= sqToBB(2, col + 1);
                    }
                }
            } else {
                if (row < 7) {
                    bitboard singlePush = (piece << 8) & ~allPieces;
                    moves |= singlePush;
                    
                    if (row == 1 && singlePush) {
                        bitboard doublePush = (singlePush << 8) & ~allPieces;
                        moves |= doublePush;
                    }
                }
                
                // Captures
                bitboard enemyPieces = blackPieces;
                
                if (row < 7 && col > 0) {
                    bitboard captureLeft = (piece << 7) & enemyPieces;
                    moves |= captureLeft;
                }
                if (row < 7 && col < 7) {
                    bitboard captureRight = (piece << 9) & enemyPieces;
                    moves |= captureRight;
                }
                
                if (row == 4 && enPassantAble) {
                    if (col > 0 && enPassantCol == col - 1) {
                        moves |= sqToBB(5, col - 1);
                    }
                    if (col < 7 && enPassantCol == col + 1) {
                        moves |= sqToBB(5, col + 1);
                    }
                }
            }
            break;
            
        case KNIGHT: {
            int knightOffsets[8][2] = {{-2,-1},{-2,1},{-1,-2},{-1,2},{1,-2},{1,2},{2,-1},{2,1}};
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; 
            
            for (int i = 0; i < 8; i++) {
                int newRank = row + knightOffsets[i][0];
                int newFile = col + knightOffsets[i][1];

                if (newRank >= 0 && newRank < 8 && newFile >= 0 && newFile < 8) {
                    bitboard target = sqToBB(newRank, newFile);

                    if (!(ownPieces & target)) {
                        moves |= target;
                    }
                }
            }
            break;
        }
            
        case BISHOP: {
            bitboard ownPieces = isWhite ? blackPieces : whitePieces;
            int bishopDirs[4][2] = {{-1,-1},{1,-1},{1,1},{-1,1}};
            
            for (int dir = 0; dir < 4; dir++) {
                int dr = bishopDirs[dir][0];
                int df = bishopDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break;
                    }
                }
            }
            break;
        }
            
        case ROOK: {
            bitboard ownPieces = isWhite ? blackPieces : whitePieces;
            int rookDirs[4][2] = {{-1,0},{0,1},{1,0},{0,-1}};
            
            for (int dir = 0; dir < 4; dir++) {
                int dr = rookDirs[dir][0];
                int df = rookDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break;
                    }
                }
            }
            break;
        }
            
        case QUEEN: {
            bitboard ownPieces = isWhite ? blackPieces : whitePieces;
            int queenDirs[8][2] = {{-1,0},{-1,1},{0,1},{1,1},{1,0},{1,-1},{0,-1},{-1,-1}};
            
            for (int dir = 0; dir < 8; dir++) {
                int dr = queenDirs[dir][0];
                int df = queenDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break;
                    }
                }
            }
            break;
        }
            
        case KING: {
            bitboard ownPieces = isWhite ? blackPieces : whitePieces;
            int kingDirs[8][2] = {{-1,-1},{-1,0},{-1,1},{0,-1},{0,1},{1,-1},{1,0},{1,1}};
            
            for (int dir = 0; dir < 8; dir++) {
                int newRank = row + kingDirs[dir][0];
                int newFile = col + kingDirs[dir][1];

                if (newRank >= 0 && newRank < 8 && newFile >= 0 && newFile < 8) {
                    bitboard target = sqToBB(newRank, newFile);
                    
                    if (!(ownPieces & target)) {
                        moves |= target;
                    }
                }
            }
            
            if (isWhite) {
                if ((blackKing & sqToBB(7, 4)) && (castle & WHITE_KINGSIDE)) {
                    if (!(allPieces & (sqToBB(7, 5) | sqToBB(7, 6)))) {
                        moves |= sqToBB(7, 6);
                    }
                }
                
                if ((blackKing & sqToBB(7, 4)) && (castle & WHITE_QUEENSIDE)) {
                    if (!(allPieces & (sqToBB(7, 1) | sqToBB(7, 2) | sqToBB(7, 3)))) {
                        moves |= sqToBB(7, 2);
                    }
                }
            } else {
                if ((whiteKing & sqToBB(0, 4)) && (castle & BLACK_KINGSIDE)) {
                    if (!(allPieces & (sqToBB(0, 5) | sqToBB(0, 6)))) {
                        moves |= sqToBB(0, 6);
                    }
                }
                
                if ((whiteKing & sqToBB(0, 4)) && (castle & BLACK_QUEENSIDE)) {
                    if (!(allPieces & (sqToBB(0, 1) | sqToBB(0, 2) | sqToBB(0, 3)))) {
                        moves |= sqToBB(0, 2);
                    }
                }
            }
            
            break;
        }
    }
    
    return moves;
}

/*

    Executes chess move if legal and updates game state
        returns struct containing check, pawnpromote, and valid flags
        handles captures, special moves, game state updates, turn switching, move validation, check/checkmate detection, piece capture tracking

*/
moveRes chessboard::makeMove(int fromRow, int fromCol, int toRow, int toCol) {
    bitboard fromBB = sqToBB(fromRow, fromCol);
    bitboard toBB = sqToBB(toRow, toCol);
    moveRes ret;
    ret.moveGood = false;
    ret.pawnPromote = false;
    ret.inCheck = false;
    
    if (!testMove(fromRow, fromCol, toRow, toCol)) {
        return ret;
    }
    if (!(validmoves & toBB)) {
        return ret;
    }
    
    int pieceType = getPieceType(fromRow, fromCol);
    bool isWhite = getPieceColor(fromRow, fromCol);
    
    bool resetEnPassantFlag = true;
    
    if (pieceType == PAWN) {
        if (isWhite && toRow == 0) {
            ret.pawnPromote = true;
        }
        else if (!isWhite && toRow == 7) {
            ret.pawnPromote = true;
        }
        
        if (abs(fromRow - toRow) == 2) {
            enPassantAble = true;
            enPassantCol = fromCol;
            resetEnPassantFlag = false;
        }
        
        if (pieceType == PAWN && abs(fromCol - toCol) == 1 && !isOccupied(toRow, toCol)) {
            if (isWhite) {
                if (fromRow == 3 && toRow == 2) {
                    bitboard capturedPawnSquare = sqToBB(fromRow, toCol);
                    whitePawns &= ~capturedPawnSquare;
                    addToGraveyard(ChessPieces::W_PAWN);
                }
            } else {
                if (fromRow == 4 && toRow == 5) {
                    bitboard capturedPawnSquare = sqToBB(fromRow, toCol);
                    blackPawns &= ~capturedPawnSquare;
                    addToGraveyard(ChessPieces::B_PAWN);
                }
            }
        }
    }

    if (pieceType == KING) {
        if (abs(toCol - fromCol) == 2) {
            int direction = (toCol > fromCol) ? 1 : -1;
            int row = fromRow;
            if (isCheck(whitetoMove)) {
                return ret;
            }
            
            for (int col = fromCol + direction; col != toCol; col += direction) {
                bitboard kingBB = isWhite ? blackKing : whiteKing;
                if (isWhite) {
                    blackKing = sqToBB(row, col);
                } else {
                    whiteKing = sqToBB(row, col);
                }
                updateCombinedBitboards();
                
                if (isCheck(whitetoMove)) {
                    if (isWhite) {
                        blackKing = kingBB;
                    } else {
                        whiteKing = kingBB;
                    }
                    updateCombinedBitboards();
                    return ret;
                }
                
                if (isWhite) {
                    blackKing = kingBB;
                } else {
                    whiteKing = kingBB;
                }
                updateCombinedBitboards();
            }
            
            if (toCol > fromCol) {
                if (isWhite) {
                    if (castle & WHITE_KINGSIDE) {
                        blackKing ^= (sqToBB(7, 4) | sqToBB(7, 6));
                        blackRooks ^= (sqToBB(7, 7) | sqToBB(7, 5));
                        updateCombinedBitboards();
                        castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        ret.moveGood = true;
                        enPassantAble = false;
                        enPassantCol = -1;
                        ret.inCheck = isCheck(!whitetoMove);
                        
                        return ret;
                    }
                } else {
                    if (castle & BLACK_KINGSIDE) {
                        whiteKing ^= (sqToBB(0, 4) | sqToBB(0, 6));
                        whiteRooks ^= (sqToBB(0, 7) | sqToBB(0, 5));
                        updateCombinedBitboards();
                        castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        ret.moveGood = true;
                        enPassantAble = false;
                        enPassantCol = -1;
                        ret.inCheck = isCheck(!whitetoMove);
                        
                        return ret;
                    }
                }
            } 
            else if (toCol < fromCol) {
                if (isWhite) {
                    if (castle & WHITE_QUEENSIDE) {
                        blackKing ^= (sqToBB(7, 4) | sqToBB(7, 2));
                        blackRooks ^= (sqToBB(7, 0) | sqToBB(7, 3));
                        updateCombinedBitboards();
                        castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        ret.moveGood = true;
                        enPassantAble = false;
                        enPassantCol = -1;
                        ret.inCheck = isCheck(!whitetoMove);
                        
                        return ret;
                    }
                } else {
                    if (castle & BLACK_QUEENSIDE) {
                        whiteKing ^= (sqToBB(0, 4) | sqToBB(0, 2));
                        whiteRooks ^= (sqToBB(0, 0) | sqToBB(0, 3));
                        updateCombinedBitboards();
                        castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        ret.moveGood = true;
                        enPassantAble = false;
                        enPassantCol = -1;
                        
                        ret.inCheck = isCheck(!whitetoMove);
                        
                        return ret;
                    }
                }
            }
        }
        
        if (isWhite) {
            castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
        } else {
            castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
        }
    }
    
    if (pieceType == ROOK) {
        if (isWhite) {
            if (fromRow == 7 && fromCol == 0) {
                castle &= ~WHITE_QUEENSIDE;
            }
            else if (fromRow == 7 && fromCol == 7) {
                castle &= ~WHITE_KINGSIDE;
            }
        } else {
            if (fromRow == 0 && fromCol == 0) {
                castle &= ~BLACK_QUEENSIDE;
            }
            else if (fromRow == 0 && fromCol == 7) {
                castle &= ~BLACK_KINGSIDE;
            }
        }
    }
    
    bool isCapture = (allPieces & toBB) != 0;
    
    if (isCapture) {
        if (toRow == 0 && toCol == 0 && (whiteRooks & toBB)) {
            castle &= ~BLACK_QUEENSIDE;
        } else if (toRow == 0 && toCol == 7 && (whiteRooks & toBB)) {
            castle &= ~BLACK_KINGSIDE;
        } else if (toRow == 7 && toCol == 0 && (blackRooks & toBB)) {
            castle &= ~WHITE_QUEENSIDE;
        } else if (toRow == 7 && toCol == 7 && (blackRooks & toBB)) {
            castle &= ~WHITE_KINGSIDE;
        }
    }
    
    if (isCapture) {
        if (whitePawns & toBB) {
            addToGraveyard(ChessPieces::W_PAWN);
            whitePawns &= ~toBB;
        }
        else if (whiteKnights & toBB) {
            addToGraveyard(ChessPieces::W_KNIGHT);
            whiteKnights &= ~toBB;
        }
        else if (whiteBishops & toBB) {
            addToGraveyard(ChessPieces::W_BISHOP);
            whiteBishops &= ~toBB;
        }
        else if (whiteRooks & toBB) {
            addToGraveyard(ChessPieces::W_ROOK);
            whiteRooks &= ~toBB;
        }
        else if (whiteQueens & toBB) {
            addToGraveyard(ChessPieces::W_QUEEN);
            whiteQueens &= ~toBB;
        }
        else if (blackPawns & toBB) {
            addToGraveyard(ChessPieces::B_PAWN);
            blackPawns &= ~toBB;
        }
        else if (blackKnights & toBB) {
            addToGraveyard(ChessPieces::B_KNIGHT);
            blackKnights &= ~toBB;
        }
        else if (blackBishops & toBB) {
            addToGraveyard(ChessPieces::B_BISHOP);
            blackBishops &= ~toBB;
        }
        else if (blackRooks & toBB) {
            addToGraveyard(ChessPieces::B_ROOK);
            blackRooks &= ~toBB;
        }
        else if (blackQueens & toBB) {
            addToGraveyard(ChessPieces::B_QUEEN);
            blackQueens &= ~toBB;
        }
    }
    
    bitboard moveMask = fromBB | toBB;
    
    switch (pieceType) {
        case PAWN:
            if (isWhite) {
                blackPawns ^= moveMask;
            } else {
                whitePawns ^= moveMask;
            }
            break;
            
        case KNIGHT:
            if (isWhite) {
                blackKnights ^= moveMask;
            } else {
                whiteKnights ^= moveMask;
            }
            break;
            
        case BISHOP:
            if (isWhite) {
                blackBishops ^= moveMask;
            } else {
                whiteBishops ^= moveMask;
            }
            break;
            
        case ROOK:
            if (isWhite) {
                blackRooks ^= moveMask;
            } else {
                whiteRooks ^= moveMask;
            }
            break;
            
        case QUEEN:
            if (isWhite) {
                blackQueens ^= moveMask;
            } else {
                whiteQueens ^= moveMask;
            }
            break;
            
        case KING:
            if (isWhite) {
                blackKing ^= moveMask;
            } else {
                whiteKing ^= moveMask;
            }
            break;
    }
    
    updateCombinedBitboards();

    if (resetEnPassantFlag) {
        enPassantAble = false;
        enPassantCol = -1;
    }
    
    bool opponentInCheck = isCheck(whitetoMove);
    ret.inCheck = opponentInCheck;
    inCheck = opponentInCheck;

    whitetoMove = !whitetoMove;
    selectedpiece = 0;
    validmoves = 0;

    bool mated = isCheckmate();
    if (mated) {
        ret.moveGood = true;
        ret.inCheck = true;
        this->init();
        return ret;
    } else {
        ret.moveGood = true;
        return ret;
    }
}

/*

    Determines if a king is in check from an enemy piece
        locates king position
        iterates through enemy pieces
        applies piece specific attack pattern checsk
        returns true if an attacking piece on king is found

*/
bool chessboard::isCheck(bool whiteK) {
    bitboard king = whiteK ? whiteKing : blackKing;
    
    if (!king) {
        return false;
    }
    
    int kingRow, kingCol;
    bbToSq(king, kingRow, kingCol);
    bitboard enemyPieces = whiteK ? blackPieces : whitePieces;
    bitboard tempEnemies = enemyPieces;
    
    while(tempEnemies) {
        bitboard enemyPiece = popLSB(tempEnemies);
        int enemyRow, enemyCol;
        bbToSq(enemyPiece, enemyRow, enemyCol);
        int pieceType = getPieceType(enemyRow, enemyCol);
        switch (pieceType) {
            case PAWN: {
                if (whitePawns & enemyPiece) { 
                    if (enemyRow - 1 == kingRow && (enemyCol + 1 == kingCol || enemyCol - 1 == kingCol)) {
                        return true;
                    }
                } else { 
                    if (enemyRow + 1 == kingRow && (enemyCol + 1 == kingCol || enemyCol - 1 == kingCol)) {
                        return true;
                    }
                }
                break;
            }
            
            case KNIGHT: {
                int dx = abs(kingCol - enemyCol);
                int dy = abs(kingRow - enemyRow);
                if ((dx == 1 && dy == 2) || (dx == 2 && dy == 1)) {
                    return true;
                }
                break;
            }
            
            case BISHOP: {
                if (abs(kingRow - enemyRow) == abs(kingCol - enemyCol)) {
                    int rowStep = (kingRow > enemyRow) ? 1 : -1;
                    int colStep = (kingCol > enemyCol) ? 1 : -1;
                    
                    bool pathClear = true;
                    int r = enemyRow + rowStep;
                    int c = enemyCol + colStep;
                    
                    while (r != kingRow && c != kingCol) {
                        if (isOccupied(r, c)) {
                            pathClear = false;
                            break;
                        }
                        r += rowStep;
                        c += colStep;
                    }
                    
                    if (pathClear) return true;
                }
                break;
            }
            
            case ROOK: {
                if (kingRow == enemyRow || kingCol == enemyCol) {
                    bool pathClear = true;
                    
                    if (kingRow == enemyRow) {
                        int step = (kingCol > enemyCol) ? 1 : -1;
                        for (int c = enemyCol + step; c != kingCol; c += step) {
                            if (isOccupied(kingRow, c)) {
                                pathClear = false;
                                break;
                            }
                        }
                    } else {
                        int step = (kingRow > enemyRow) ? 1 : -1;
                        for (int r = enemyRow + step; r != kingRow; r += step) {
                            if (isOccupied(r, kingCol)) {
                                pathClear = false;
                                break;
                            }
                        }
                    }
                    
                    if (pathClear) return true;
                }
                break;
            }
            
            case QUEEN: {
                bool diagonalAttack = abs(kingRow - enemyRow) == abs(kingCol - enemyCol);
                bool straightAttack = kingRow == enemyRow || kingCol == enemyCol;
                
                if (diagonalAttack) {
                    int rowStep = (kingRow > enemyRow) ? 1 : -1;
                    int colStep = (kingCol > enemyCol) ? 1 : -1;
                    
                    bool pathClear = true;
                    int r = enemyRow + rowStep;
                    int c = enemyCol + colStep;
                    
                    while (r != kingRow && c != kingCol) {
                        if (isOccupied(r, c)) {
                            pathClear = false;
                            break;
                        }
                        r += rowStep;
                        c += colStep;
                    }
                    
                    if (pathClear) return true;
                }
                
                if (straightAttack) {
                    bool pathClear = true;
                    
                    if (kingRow == enemyRow) {
                        int step = (kingCol > enemyCol) ? 1 : -1;
                        for (int c = enemyCol + step; c != kingCol; c += step) {
                            if (isOccupied(kingRow, c)) {
                                pathClear = false;
                                break;
                            }
                        }
                    } else {
                        int step = (kingRow > enemyRow) ? 1 : -1;
                        for (int r = enemyRow + step; r != kingRow; r += step) {
                            if (isOccupied(r, kingCol)) {
                                pathClear = false;
                                break;
                            }
                        }
                    }
                    
                    if (pathClear) return true;
                }
                break;
            }
            
            case KING: {
                int dx = abs(kingCol - enemyCol);
                int dy = abs(kingRow - enemyRow);
                if (dx <= 1 && dy <= 1) {
                    return true;
                }
                break;
            }
        }
    }
    
    return false;
}


/*

    Determines if current player is in checkmate
        first determine if in check
        generate all possible legal moves for player in check to see if it will break them out of check
        if any legal move is found, return false, else return true

*/
bool chessboard::isCheckmate() {
    bool isWhiteKing = !whitetoMove;
    if (!isCheck(isWhiteKing)) return false;
        bitboard ownPieces = isWhiteKing ? whitePieces : blackPieces;
        bitboard tempPieces = ownPieces;
    
    while (tempPieces) {
        bitboard piece = popLSB(tempPieces);
        int piece_row;
        int piece_col;
        bbToSq(piece, piece_row, piece_col);
        
        bitboard moves = genMoves(piece_row, piece_col);
        bitboard tempMoves = moves;
        
        while (tempMoves) {
            bitboard move = popLSB(tempMoves);
            int move_row;
            int move_col;
            bbToSq(move, move_row, move_col);
            
            if (testMove(piece_row, piece_col, move_row, move_col)) {
                return false;
            }
        }
    }
    return true;
}

/*

    Check if a move would leave the current players king in check
        save current board state
        execute a temporary move
        check if players king would be in check
        restore board state
        return true if move is legal, else false

*/
bool chessboard::testMove(int fromRow, int fromCol, int toRow, int toCol) {
    bitboard savedWhitePawns = whitePawns;
    bitboard savedWhiteKnights = whiteKnights;
    bitboard savedWhiteBishops = whiteBishops;
    bitboard savedWhiteRooks = whiteRooks;
    bitboard savedWhiteQueens = whiteQueens;
    bitboard savedWhiteKing = whiteKing;
    
    bitboard savedBlackPawns = blackPawns;
    bitboard savedBlackKnights = blackKnights;
    bitboard savedBlackBishops = blackBishops;
    bitboard savedBlackRooks = blackRooks;
    bitboard savedBlackQueens = blackQueens;
    bitboard savedBlackKing = blackKing;
    
    bitboard savedWhitePieces = whitePieces;
    bitboard savedBlackPieces = blackPieces;
    bitboard savedAllPieces = allPieces;
    
    bitboard fromBB = sqToBB(fromRow, fromCol);
    bitboard toBB = sqToBB(toRow, toCol);
    
    int pieceType = getPieceType(fromRow, fromCol);
    bool isWhite = getPieceColor(fromRow, fromCol);
    
    if (allPieces & toBB) {
        if (whitePawns & toBB) whitePawns &= ~toBB;
        else if (whiteKnights & toBB) whiteKnights &= ~toBB;
        else if (whiteBishops & toBB) whiteBishops &= ~toBB;
        else if (whiteRooks & toBB) whiteRooks &= ~toBB;
        else if (whiteQueens & toBB) whiteQueens &= ~toBB;
        
        else if (blackPawns & toBB) blackPawns &= ~toBB;
        else if (blackKnights & toBB) blackKnights &= ~toBB;
        else if (blackBishops & toBB) blackBishops &= ~toBB;
        else if (blackRooks & toBB) blackRooks &= ~toBB;
        else if (blackQueens & toBB) blackQueens &= ~toBB;
    }
    
    if (pieceType == PAWN && abs(fromCol - toCol) == 1 && !isOccupied(toRow, toCol)) {
        if (isWhite && fromRow == 3 && toRow == 2) {
            bitboard capturedPawnSquare = sqToBB(fromRow, toCol);
            whitePawns &= ~capturedPawnSquare;
        } else if (!isWhite && fromRow == 4 && toRow == 5) {
            bitboard capturedPawnSquare = sqToBB(fromRow, toCol);
            blackPawns &= ~capturedPawnSquare;
        }
    }
    
    bitboard moveMask = fromBB | toBB;
    
    switch (pieceType) {
        case PAWN:
            if (isWhite) blackPawns ^= moveMask;
            else whitePawns ^= moveMask;
            break;
        case KNIGHT:
            if (isWhite) blackKnights ^= moveMask;
            else whiteKnights ^= moveMask;
            break;
        case BISHOP:
            if (isWhite) blackBishops ^= moveMask;
            else whiteBishops ^= moveMask;
            break;
        case ROOK:
            if (isWhite) blackRooks ^= moveMask;
            else whiteRooks ^= moveMask;
            break;
        case QUEEN:
            if (isWhite) blackQueens ^= moveMask;
            else whiteQueens ^= moveMask;
            break;
        case KING:
            if (isWhite) blackKing ^= moveMask;
            else whiteKing ^= moveMask;
            break;
    }
    
    updateCombinedBitboards();
    
    bool kingInCheck = isCheck(!whitetoMove);
    
    whitePawns = savedWhitePawns;
    whiteKnights = savedWhiteKnights;
    whiteBishops = savedWhiteBishops;
    whiteRooks = savedWhiteRooks;
    whiteQueens = savedWhiteQueens;
    whiteKing = savedWhiteKing;
    
    blackPawns = savedBlackPawns;
    blackKnights = savedBlackKnights;
    blackBishops = savedBlackBishops;
    blackRooks = savedBlackRooks;
    blackQueens = savedBlackQueens;
    blackKing = savedBlackKing;
    
    whitePieces = savedWhitePieces;
    blackPieces = savedBlackPieces;
    allPieces = savedAllPieces;

    return !kingInCheck;
}

/*

    Places a specific piece type at a given row,col
        clears specified square on all piece bitboards
        sets bit for specified square on appropriate piece bitboard
        updates combined bitboards
        Used mainly for pawn promotion

*/
void chessboard::setPiece(int row, int col, int pieceType) {

    bitboard square = sqToBB(row, col);  
    whitePawns &= ~square;
    whiteKnights &= ~square;
    whiteBishops &= ~square;
    whiteRooks &= ~square;
    whiteQueens &= ~square;
    whiteKing &= ~square;
    
    blackPawns &= ~square;
    blackKnights &= ~square;
    blackBishops &= ~square;
    blackRooks &= ~square;
    blackQueens &= ~square;
    blackKing &= ~square;
    
    switch(pieceType)
    {
    case ChessPieces::W_PAWN:
        blackPawns |= square;
            break;
    case ChessPieces::W_KNIGHT:
        blackKnights |= square;
            break;
    case ChessPieces::W_BISHOP:
        blackBishops |= square;
            break;
    case ChessPieces::W_ROOK:
        blackRooks |= square;
            break;
    case ChessPieces::W_QUEEN:
        blackQueens |= square;
            break;
    case ChessPieces::W_KING:
        blackKing |= square;
            break;
    case ChessPieces::B_PAWN:
        whitePawns |= square;
            break;
    case ChessPieces::B_KNIGHT:
        whiteKnights |= square;
            break;
    case ChessPieces::B_BISHOP:
        whiteBishops |= square;
            break;
    case ChessPieces::B_ROOK:
        whiteRooks |= square;
            break;
    case ChessPieces::B_QUEEN:
        whiteQueens |= square;
            break;
    case ChessPieces::B_KING:
        whiteKing |= square;
            break;
    default:
        break;
    }
    updateCombinedBitboards();
}

/*

    Add piece type to graveyard

*/
void chessboard::addToGraveyard(ChessPieces::pieces piece) {
    this->graveyard.push_back(piece);
}

/*

    Clear piece graveyard 

*/
void chessboard::clearGraveyard() {
	this->graveyard.clear();
}

/*

    Helper to print chess board for visual testing on sw side

*/
void chessboard::printBoard() {
    printf("   0 1 2 3 4 5 6 7\n");
    printf(" +-----------------+\n");
    
    for (int rank = 0; rank < 8; rank++) {
        printf("%d| ", rank);
        
        for (int file = 0; file < 8; file++) {
            bitboard square = sqToBB(rank, file);
            char pieceChar = '.';
            if (whitePawns & square) pieceChar = 'P';
            else if (whiteKnights & square) pieceChar = 'N';
            else if (whiteBishops & square) pieceChar = 'B';
            else if (whiteRooks & square) pieceChar = 'R';
            else if (whiteQueens & square) pieceChar = 'Q';
            else if (whiteKing & square) pieceChar = 'K';
            else if (blackPawns & square) pieceChar = 'p';
            else if (blackKnights & square) pieceChar = 'n';
            else if (blackBishops & square) pieceChar = 'b';
            else if (blackRooks & square) pieceChar = 'r';
            else if (blackQueens & square) pieceChar = 'q';
            else if (blackKing & square) pieceChar = 'k';
            
            printf("%c ", pieceChar);
        }
        printf("|\n");
    }
    printf(" +-----------------+\n");
    printf("Turn: %s\n", whitetoMove ? "White" : "Black");
}

/*

    Get array of board layout with integers related the chesspieces enum
        used to create an easy way for front end to work with back end intuitively

*/
void chessboard::getBoardArray(int boardArray[64]) {
	for (int i = 0; i < 64; i++) {
        boardArray[i] = ChessPieces::NO_PIECE;
    }
        for (int row = 0; row < 8; row++) {
        for (int col = 0; col < 8; col++) {
            int index = row * 8 + col;
            bitboard square = sqToBB(row, col);
            if (whitePawns & square) boardArray[index] = ChessPieces::W_PAWN;
            else if (whiteKnights & square) boardArray[index] = ChessPieces::W_KNIGHT;
            else if (whiteBishops & square) boardArray[index] = ChessPieces::W_BISHOP;
            else if (whiteRooks & square) boardArray[index] = ChessPieces::W_ROOK;
            else if (whiteQueens & square) boardArray[index] = ChessPieces::W_QUEEN;
            else if (whiteKing & square) boardArray[index] = ChessPieces::W_KING;
            else if (blackPawns & square) boardArray[index] = ChessPieces::B_PAWN;
            else if (blackKnights & square) boardArray[index] = ChessPieces::B_KNIGHT;
            else if (blackBishops & square) boardArray[index] = ChessPieces::B_BISHOP;
            else if (blackRooks & square) boardArray[index] = ChessPieces::B_ROOK;
            else if (blackQueens & square) boardArray[index] = ChessPieces::B_QUEEN;
            else if (blackKing & square) boardArray[index] = ChessPieces::B_KING;
        }
    }
}



