#include <stdio.h>
#include "chessboard.h"
#include <iostream>
#include <iomanip>

using namespace std;

void scholarsMate_checkmateTest() {
    chessboard board;
    board.init();
    cout << "******************************\nSCHOLARS MATE CHECKMATE TEST\n******************************";
    cout << "\r\n-------- Initial board state ----------\r\n";
    board.printBoard();

    int row_src = 6;    
    int col_src = 4;     
    int row_dest = 4;    
    int col_dest = 4;   
    board.selectPiece(row_src, col_src);
    bool movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    if (movegood) {
        cout << "\r\n-------- e2 to e4 pawn push success ----------\r\n";
    } else {
        cout << "\r\n Pawn push failed on e2 to e4 \r\n";
    }
    board.printBoard();

    row_src = 1;   
    col_src = 4;     
    row_dest = 3;    
    col_dest = 4;    
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- pawn push to e5 sucess ----------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 5;    
    row_dest = 4;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------- bishop to 4,2 ----------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 1;    
    row_dest = 2;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n -------- knight from 0,1 to 2,2 ---------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 3;    
    row_dest = 3;
    col_dest = 7;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- queen to 3,7 ---------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 6;    
    row_dest = 2;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------ knight jump to 2,5 -------\r\n";
    board.printBoard();

    row_src = 3; 
    col_src = 7;    
    row_dest = 1;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queen checkmates on 1,5 ------- \r\n";
    board.printBoard();

    // row_src = 1; 
    // col_src = 0;    
    // row_dest = 3;
    // col_dest = 0;   
    // board.selectPiece(row_src, col_src);
    // movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    // cout << "\r\n------ pawn push ------- \r\n";
    // board.printBoard();

    int boardarr[64] = {0}; 

    board.getBoardArray(boardarr);

    cout << endl << "Board array: " << endl;
    for (int row = 0; row < 8; row++) {
        for (int col = 0; col < 8; col++) {
            int index = row * 8 + col;
            cout << setw(2) << boardarr[index] << " ";
        }
        cout << endl; 
    }
}

void castle_test() {
    chessboard board;
    board.init();
    cout << "\r\n-------- Initial board state ----------\r\n";
    board.printBoard();

    int row_src = 6;    
    int col_src = 4;     
    int row_dest = 4;    
    int col_dest = 4;   
    board.selectPiece(row_src, col_src);
    bool movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    if (movegood) {
        cout << "\r\n-------- e2 to e4 pawn push success ----------\r\n";
    } else {
        cout << "\r\n Pawn push failed on e2 to e4 \r\n";
    }
    board.printBoard();

    row_src = 1;   
    col_src = 4;     
    row_dest = 3;    
    col_dest = 4;    
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- pawn push to e5 sucess ----------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 5;    
    row_dest = 4;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------- bishop to 4,2 ----------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 1;    
    row_dest = 2;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n -------- knight from 0,1 to 2,2 ---------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 6;    
    row_dest = 5;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- night to 5,5 ---------\r\n";
    board.printBoard();

    row_src = 1; 
    col_src = 3;    
    row_dest = 3;
    col_dest = 3;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------ pawn push to 3,3 -------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 4;    
    row_dest = 7;
    col_dest = 6;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ kingside castle ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 2;    
    row_dest = 3;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ develop bishop ------- \r\n";
    board.printBoard();

    row_src = 6; 
    col_src = 0;    
    row_dest = 5;
    col_dest = 0;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ pawn push 1st col ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 3;    
    row_dest = 1;
    col_dest = 3;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queen up 1 ------- \r\n";
    board.printBoard();

    row_src = 5; 
    col_src = 0;    
    row_dest = 4;
    col_dest = 0;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ pawn push 1st col x2 ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 4;    
    row_dest = 0;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    movegood = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queenside castle ------- \r\n";
    board.printBoard();

    int boardarr[64] = {0}; 

    board.getBoardArray(boardarr);

    cout << endl << "Board array: " << endl;
    for (int row = 0; row < 8; row++) {
        for (int col = 0; col < 8; col++) {
            int index = row * 8 + col;
            cout << setw(2) << boardarr[index] << " ";
        }
        cout << endl; 
    }
}

// int main_test_board() {
//     scholarsMate_checkmateTest();
//     return 0;
// }

int main() {
    //scholarsMate_checkmateTest();
    castle_test();
    return 0;
}