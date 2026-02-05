#include "chessboard.h"
#include <stdlib.h>
#include <stdio.h>
#include <iostream>


const bitboard FILE_A = 0x0101010101010101ULL;
const bitboard FILE_H = 0x8080808080808080ULL;
const bitboard RANK_1 = 0xFF00000000000000ULL;
const bitboard RANK_8 = 0x00000000000000FFULL;

using namespace std;

chessboard::chessboard() {
    init();
}

void chessboard::init() {
    whitePawns   = 0x000000000000FF00ULL;  // Rank 2
    whiteKnights = 0x0000000000000042ULL;  // b1, g1
    whiteBishops = 0x0000000000000024ULL;  // c1, f1
    whiteRooks   = 0x0000000000000081ULL;  // a1, h1
    whiteQueens  = 0x0000000000000008ULL;  // d1
    whiteKing    = 0x0000000000000010ULL;  // e1
    
    // Black pieces (top of board)
    blackPawns   = 0x00FF000000000000ULL;  // Rank 7
    blackKnights = 0x4200000000000000ULL;  // b8, g8
    blackBishops = 0x2400000000000000ULL;  // c8, f8
    blackRooks   = 0x8100000000000000ULL;  // a8, h8
    blackQueens  = 0x0800000000000000ULL;  // d8
    blackKing    = 0x1000000000000000ULL;  // e8

    updateCombinedBitboards();

    whitetoMove = true;
    selectedpiece = 0;
    validmoves = 0;
    castle = WHITE_KINGSIDE | WHITE_QUEENSIDE | BLACK_KINGSIDE | BLACK_QUEENSIDE;
}

void chessboard::updateCombinedBitboards() {
    whitePieces = whitePawns | whiteKnights | whiteBishops | whiteRooks | whiteQueens | whiteKing;

    blackPieces = blackPawns | blackKnights | blackBishops | blackRooks | blackQueens | blackKing;

    allPieces = whitePieces | blackPieces;
}

bitboard sqToBB(int row, int col) {
    return 1ULL << (row*8 + col);
}

void bbToSq(bitboard b, int& row, int& col) {
    int square = getLSBIndex(b);
    row = square / 8;
    col = square % 8;
}

int getLSBIndex(bitboard b) {
    if (b == 0) {
        return -1;
    }
    // built in funct to get trailing zeros
    return __builtin_ctzll(b);
}

bitboard popLSB(bitboard& b) {
    bitboard lsb = b & -b;
    b &= b - 1;
    return lsb;
}

int chessboard::getPieceType(int row, int col) {
    bitboard square = sqToBB(row, col);
    
    // Check piece by piece to see which bitboard contains this square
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

// Get the piece color at a specific position
bool chessboard::getPieceColor(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (whitePieces & square) == 0;
}

bitboard chessboard::getPieceBitboard(int pieceType, bool isWhite) {
    switch(pieceType) {
        case PAWN: return isWhite ? whitePawns : blackPawns;
        case KNIGHT: return isWhite ? whiteKnights : blackKnights;
        case BISHOP: return isWhite ? whiteBishops : blackBishops;
        case ROOK: return isWhite ? whiteRooks : blackRooks;
        case QUEEN: return isWhite ? whiteQueens : blackQueens;
        case KING: return isWhite ? whiteKing : blackKing;
        default: return 0;
    }
}

// Check if a square is occupied
bool chessboard::isOccupied(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (allPieces & square) != 0;
}

bool chessboard::isSelected(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (selectedpiece & square) != 0;
}

// Check if a square is a valid move for the selected piece
bool chessboard::isMoveValid(int row, int col) {
    bitboard square = sqToBB(row, col);
    return (validmoves & square) != 0;
}

bool chessboard::selectPiece(int rank, int file) {
    bitboard square = sqToBB(rank, file);
    // Check if square has a piece
    if (!(allPieces & square)) {
        return false; // No piece here
    }
    
    // Get the piece color
    bool isWhite = getPieceColor(rank, file);
    
    // Check if the piece matches the current player's turn
    if ((whitetoMove && isWhite) || (!whitetoMove && !isWhite)) {
        selectedpiece = square;
        validmoves = genMoves(rank, file);
        return true;
    }
    
    return false;
}

void chessboard::deselect() {
    selectedpiece = 0;
    validmoves = 0;
}

bitboard chessboard::genMoves(int row, int col) {
    bitboard piece = sqToBB(row, col);
    bitboard moves = 0;
    
    // Use the corrected color determination method
    bool isWhite = getPieceColor(row, col);
    
    // Get piece type
    int pieceType = getPieceType(row, col);
    
    // Based on piece type, generate appropriate moves
    switch (pieceType) {
        case PAWN:
            // Pawn moves
            if (isWhite) {
                // Single push
                if (row > 0) {
                    bitboard singlePush = (piece >> 8) & ~allPieces;
                    moves |= singlePush;
                    
                    // Double push from starting row
                    if (row == 6 && singlePush) {
                        moves |= (singlePush >> 8) & ~allPieces;
                    }
                }
                
                // Captures
                bitboard enemyPieces = whitePieces; // Flipped per our color correction
                
                if (row > 0 && col > 0) {
                    bitboard captureLeft = (piece >> 9) & enemyPieces;
                    moves |= captureLeft;
                }
                if (row > 0 && col < 7) {
                    bitboard captureRight = (piece >> 7) & enemyPieces;
                    moves |= captureRight;
                }
                
                // En passant excluded as requested
            } else {
                // Black pawn moves (mirror of white)
                if (row < 7) {
                    bitboard singlePush = (piece << 8) & ~allPieces;
                    moves |= singlePush;
                    
                    // Double push from starting row
                    if (row == 1 && singlePush) {
                        moves |= (singlePush << 8) & ~allPieces;
                    }
                }
                
                // Captures
                bitboard enemyPieces = blackPieces; // Flipped per our color correction
                
                if (row < 7 && col > 0) {
                    bitboard captureLeft = (piece << 7) & enemyPieces;
                    moves |= captureLeft;
                }
                if (row < 7 && col < 7) {
                    bitboard captureRight = (piece << 9) & enemyPieces;
                    moves |= captureRight;
                }
                
            }
            break;
            
        case KNIGHT: {
            // Knight moves - offsets from current position
            int knightOffsets[8][2] = {{-2,-1},{-2,1},{-1,-2},{-1,2},{1,-2},{1,2},{2,-1},{2,1}};
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; // Flipped colors
            
            for (int i = 0; i < 8; i++) {
                int newRank = row + knightOffsets[i][0];
                int newFile = col + knightOffsets[i][1];
                
                // Check if the move is on the board
                if (newRank >= 0 && newRank < 8 && newFile >= 0 && newFile < 8) {
                    bitboard target = sqToBB(newRank, newFile);
                    
                    // Add the move if the square is empty or has an enemy piece
                    if (!(ownPieces & target)) {
                        moves |= target;
                    }
                }
            }
            break;
        }
            
        case BISHOP: {
            // Bishop moves - diagonal sliding
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; // Flipped colors
            int bishopDirs[4][2] = {{-1,-1},{1,-1},{1,1},{-1,1}};
            
            for (int dir = 0; dir < 4; dir++) {
                int dr = bishopDirs[dir][0];
                int df = bishopDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    
                    // Check if we're still on the board
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    // If square is empty, add it to moves
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        // If square has an enemy piece, add it and stop
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break; // Can't move further in this direction
                    }
                }
            }
            break;
        }
            
        case ROOK: {
            // Rook moves - horizontal and vertical sliding
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; // Flipped colors
            int rookDirs[4][2] = {{-1,0},{0,1},{1,0},{0,-1}};
            
            for (int dir = 0; dir < 4; dir++) {
                int dr = rookDirs[dir][0];
                int df = rookDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    
                    // Check if we're still on the board
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    // If square is empty, add it to moves
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        // If square has an enemy piece, add it and stop
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break; // Can't move further in this direction
                    }
                }
            }
            break;
        }
            
        case QUEEN: {
            // Queen moves - combination of bishop and rook
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; // Flipped colors
            int queenDirs[8][2] = {{-1,0},{-1,1},{0,1},{1,1},{1,0},{1,-1},{0,-1},{-1,-1}};
            
            for (int dir = 0; dir < 8; dir++) {
                int dr = queenDirs[dir][0];
                int df = queenDirs[dir][1];
                
                for (int step = 1; step < 8; step++) {
                    int newRank = row + dr * step;
                    int newFile = col + df * step;
                    
                    // Check if we're still on the board
                    if (newRank < 0 || newRank > 7 || newFile < 0 || newFile > 7) break;
                    
                    bitboard target = sqToBB(newRank, newFile);
                    
                    // If square is empty, add it to moves
                    if (!(allPieces & target)) {
                        moves |= target;
                    } else {
                        // If square has an enemy piece, add it and stop
                        if (!(ownPieces & target)) {
                            moves |= target;
                        }
                        break; // Can't move further in this direction
                    }
                }
            }
            break;
        }
            
        case KING: {
            // King moves - one square in any direction
            bitboard ownPieces = isWhite ? blackPieces : whitePieces; // Flipped colors
            int kingDirs[8][2] = {{-1,-1},{-1,0},{-1,1},{0,-1},{0,1},{1,-1},{1,0},{1,1}};
            
            for (int dir = 0; dir < 8; dir++) {
                int newRank = row + kingDirs[dir][0];
                int newFile = col + kingDirs[dir][1];
                
                // Check if the move is on the board
                if (newRank >= 0 && newRank < 8 && newFile >= 0 && newFile < 8) {
                    bitboard target = sqToBB(newRank, newFile);
                    
                    // Add the move if the square is empty or has an enemy piece
                    if (!(ownPieces & target)) {
                        moves |= target;
                    }
                }
            }
            
            // Castling logic with proper square checking
            if (isWhite) {
                // Check if e1 is occupied by white king (accounting for your color inversion)
                if ((blackKing & sqToBB(7, 4)) && (castle & WHITE_KINGSIDE)) {
                    // Kingside castling
                    // Check if squares between king and rook are empty
                    if (!(allPieces & (sqToBB(7, 5) | sqToBB(7, 6)))) {
                        // Add castling destination
                        moves |= sqToBB(7, 6);
                    }
                }
                
                if ((blackKing & sqToBB(7, 4)) && (castle & WHITE_QUEENSIDE)) {
                    // Queenside castling
                    // Check if squares between king and rook are empty
                    if (!(allPieces & (sqToBB(7, 1) | sqToBB(7, 2) | sqToBB(7, 3)))) {
                        // Add castling destination
                        moves |= sqToBB(7, 2);
                    }
                }
            } else {
                // Check if e8 is occupied by black king (accounting for your color inversion)
                if ((whiteKing & sqToBB(0, 4)) && (castle & BLACK_KINGSIDE)) {
                    // Kingside castling
                    // Check if squares between king and rook are empty
                    if (!(allPieces & (sqToBB(0, 5) | sqToBB(0, 6)))) {
                        // Add castling destination
                        moves |= sqToBB(0, 6);
                    }
                }
                
                if ((whiteKing & sqToBB(0, 4)) && (castle & BLACK_QUEENSIDE)) {
                    // Queenside castling
                    // Check if squares between king and rook are empty
                    if (!(allPieces & (sqToBB(0, 1) | sqToBB(0, 2) | sqToBB(0, 3)))) {
                        // Add castling destination
                        moves |= sqToBB(0, 2);
                    }
                }
            }
            
            break;
        }
    }
    
    return moves;
}

bool chessboard::makeMove(int fromRow, int fromCol, int toRow, int toCol) {
    
    bitboard fromBB = sqToBB(fromRow, fromCol);
    bitboard toBB = sqToBB(toRow, toCol);
    
    // Check if the move is valid
    if (!(validmoves & toBB)) {
        return false;
    }
    
    // Get the piece type and color
    int pieceType = getPieceType(fromRow, fromCol);
    bool isWhite = getPieceColor(fromRow, fromCol);
    
    // Special handling for castling
    if (pieceType == KING) {
        // Detect castling by checking if king moves 2 squares horizontally
        if (abs(toCol - fromCol) == 2) {
            // Handle kingside castling (king moves to the right)
            if (toCol > fromCol) {
                if (isWhite) {
                    // White kingside castle
                    if (castle & WHITE_KINGSIDE) {
                        // Move king
                        blackKing ^= (sqToBB(7, 4) | sqToBB(7, 6));
                        // Move rook
                        blackRooks ^= (sqToBB(7, 7) | sqToBB(7, 5));
                        // Update combined bitboards
                        updateCombinedBitboards();
                        // Clear castling rights for this king
                        castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
                        // Switch turns and return
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        return true;
                    }
                } else {
                    // Black kingside castle
                    if (castle & BLACK_KINGSIDE) {
                        // Move king
                        whiteKing ^= (sqToBB(0, 4) | sqToBB(0, 6));
                        // Move rook
                        whiteRooks ^= (sqToBB(0, 7) | sqToBB(0, 5));
                        // Update combined bitboards
                        updateCombinedBitboards();
                        // Clear castling rights for this king
                        castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
                        // Switch turns and return
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        return true;
                    }
                }
            } 
            // Handle queenside castling (king moves to the left)
            else if (toCol < fromCol) {
                if (isWhite) {
                    // White queenside castle
                    if (castle & WHITE_QUEENSIDE) {
                        // Move king
                        blackKing ^= (sqToBB(7, 4) | sqToBB(7, 2));
                        // Move rook
                        blackRooks ^= (sqToBB(7, 0) | sqToBB(7, 3));
                        // Update combined bitboards
                        updateCombinedBitboards();
                        // Clear castling rights for this king
                        castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
                        // Switch turns and return
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        return true;
                    }
                } else {
                    // Black queenside castle
                    if (castle & BLACK_QUEENSIDE) {
                        // Move king
                        whiteKing ^= (sqToBB(0, 4) | sqToBB(0, 2));
                        // Move rook
                        whiteRooks ^= (sqToBB(0, 0) | sqToBB(0, 3));
                        // Update combined bitboards
                        updateCombinedBitboards();
                        // Clear castling rights for this king
                        castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
                        // Switch turns and return
                        whitetoMove = !whitetoMove;
                        selectedpiece = 0;
                        validmoves = 0;
                        return true;
                    }
                }
            }
        }
        
        // Update castling rights when king moves
        if (isWhite) {
            castle &= ~(WHITE_KINGSIDE | WHITE_QUEENSIDE);
        } else {
            castle &= ~(BLACK_KINGSIDE | BLACK_QUEENSIDE);
        }
    }
    
    // Update castling rights when rooks move
    if (pieceType == ROOK) {
        if (isWhite) {
            // White's a1 rook moved
            if (fromRow == 7 && fromCol == 0) {
                castle &= ~WHITE_QUEENSIDE;
            }
            // White's h1 rook moved
            else if (fromRow == 7 && fromCol == 7) {
                castle &= ~WHITE_KINGSIDE;
            }
        } else {
            // Black's a8 rook moved
            if (fromRow == 0 && fromCol == 0) {
                castle &= ~BLACK_QUEENSIDE;
            }
            // Black's h8 rook moved
            else if (fromRow == 0 && fromCol == 7) {
                castle &= ~BLACK_KINGSIDE;
            }
        }
    }
    
    // Check for capture
    bool isCapture = (allPieces & toBB) != 0;
    
    // Update castling rights when rooks are captured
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
    
    // Remove any captured pieces
    if (isCapture) {
        // Remove from the appropriate bitboard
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
    
    // Move the piece (clear old position, set new position)
    bitboard moveMask = fromBB | toBB;
    
    // Based on our flipped colors: white pieces use black bitboards and vice versa
    switch (pieceType) {
        case PAWN:
            if (isWhite) {
                blackPawns ^= moveMask;  // XOR will toggle both positions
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
    
    // Check if the move resulted in the opponent's king being in check
    bool opponent = !whitetoMove;
    bool check = isCheck(opponent);
    
    // Switch turns
    whitetoMove = !whitetoMove;
    selectedpiece = 0;
    validmoves = 0;
    
    // If the opponent is in check, test for checkmate IMMEDIATELY
    if (check) {
        // Test for checkmate
        bool mated = isCheckmate();
        cout << "\nCheckmate test result: " << (mated ? "true" : "false");
        
        if (mated) {
            cout << "\n==========================================";
            cout << "\n    CHECKMATE! " << (!whitetoMove ? "WHITE" : "BLACK") << " WINS!";
            cout << "\n==========================================";
            
            // Reset the board immediately
            init();
            
            cout << "\nBoard has been reset. Start a new game.\n";
            
            // Return true to indicate the move was successful (and ended the game)
            return true;
        } else {
            cout << "\nCheck! " << (whitetoMove ? "White" : "Black") << " king is in check!";
        }
    }
    
    return true;
}

bool chessboard::isCheck(bool whiteK) {
    // Get the correct king bitboard based on color
    bitboard king = whiteK ? whiteKing : blackKing;
    
    if (!king) {
        return false;
    }
    
    int kingrow;
    int kingcol;
    bbToSq(king, kingrow, kingcol);
    
    // Get opponent pieces
    bitboard opponents = whiteKing ? blackPieces : whitePieces;
    bitboard tempOpponents = opponents; // Create a copy to modify
    
    while(tempOpponents) {
        bitboard piece = popLSB(tempOpponents);
        int opponent_row;
        int opponent_col;
        bbToSq(piece, opponent_row, opponent_col);
        
        // Generate moves for this opponent
        bitboard opponentMoves = genMoves(opponent_row, opponent_col);
        
        // Check if king is in the attack range
        if (opponentMoves & king) {
            return true;
        }
    }
    return false;
}

bool chessboard::isCheckmate() {
    // First check if the current player is in check
    bool isWhiteKing = whitetoMove;
    if (!isCheck(isWhiteKing)) return false;
    
    // Look at all pieces of the current player
    bitboard ownPieces = isWhiteKing ? whitePieces : blackPieces;
    bitboard tempPieces = ownPieces; // Make a copy to iterate through
    
    while (tempPieces) {
        bitboard piece = popLSB(tempPieces);
        int piece_row;
        int piece_col;
        bbToSq(piece, piece_row, piece_col);
        
        // Generate moves for this piece
        bitboard moves = genMoves(piece_row, piece_col);
        bitboard tempMoves = moves; // Make a copy to iterate through
        
        // For each possible move, check if it gets us out of check
        while (tempMoves) {
            bitboard move = popLSB(tempMoves);
            int move_row;
            int move_col;
            bbToSq(move, move_row, move_col);
            
            // Test if this move escapes check
            if (testMove(piece_row, piece_col, move_row, move_col)) {
                return false; // Found a move that escapes check
            }
        }
    }
    // No move escapes check
    return true;
}

bool chessboard::testMove(int piece_row, int piece_col, int move_row, int move_col) {
    // Save current state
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
    
    // Make the move
    bitboard fromBB = sqToBB(piece_row, piece_col);
    bitboard toBB = sqToBB(move_row, move_col);
    
    int pieceType = getPieceType(piece_row, piece_col);
    bool isWhite = getPieceColor(piece_row, piece_col);
    
    // Remove captured piece if any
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
    
    // Move the piece
    bitboard moveMask = fromBB | toBB;
    
    // Use the proper bitboards for the color (our colors are flipped!)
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
    
    // Update combined bitboards
    updateCombinedBitboards();
    
    // Check if king is still in check - whitetoMove indicates whose turn it is
    bool stillInCheck = isCheck(whitetoMove);
    
    // Restore state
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
    
    // Return true if the move gets out of check
    return !stillInCheck;
}

void chessboard::printBoard() {
    printf("   0 1 2 3 4 5 6 7\n");
    printf(" +-----------------+\n");
    
    for (int rank = 0; rank < 8; rank++) {
        printf("%d| ", rank);
        
        for (int file = 0; file < 8; file++) {
            bitboard square = sqToBB(rank, file);
            char pieceChar = '.';  // Default to empty
            
            // Check each piece type separately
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

void chessboard::getBoardArray(int boardArray[64]) {
    // Initialize all elements to 0 (empty)
    for (int i = 0; i < 64; i++) {
        boardArray[i] = 0;
    }
    
    // Fill in the array based on bitboards
    for (int row = 0; row < 8; row++) {
        for (int col = 0; col < 8; col++) {
            int index = row * 8 + col;
            bitboard square = sqToBB(row, col);
            
            // White pieces
            if (whitePawns & square) boardArray[index] = 1;
            else if (whiteKnights & square) boardArray[index] = 2;
            else if (whiteBishops & square) boardArray[index] = 3;
            else if (whiteRooks & square) boardArray[index] = 4;
            else if (whiteQueens & square) boardArray[index] = 5;
            else if (whiteKing & square) boardArray[index] = 6;
            
            // Black pieces
            else if (blackPawns & square) boardArray[index] = 7;
            else if (blackKnights & square) boardArray[index] = 8;
            else if (blackBishops & square) boardArray[index] = 9;
            else if (blackRooks & square) boardArray[index] = 10;
            else if (blackQueens & square) boardArray[index] = 11;
            else if (blackKing & square) boardArray[index] = 12;
        }
    }
}