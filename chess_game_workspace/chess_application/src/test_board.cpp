#include <stdio.h>
#include "chessboard.h"
#include <iostream>
#include <iomanip>

using namespace std;

/*********************************************************************

FILE USED TO MANUALLY TEST FEATURES BY OUTPUTTING TO TERMINAL

**********************************************************************/

void scholarsMate_checkmateTest() {
    chessboard board;
    moveRes m;
    board.init();
    cout << "******************************\nSCHOLARS MATE CHECKMATE TEST\n******************************";
    cout << "\r\n-------- Initial board state ----------\r\n";
    board.printBoard();

    int row_src = 6;    
    int col_src = 4;     
    int row_dest = 4;    
    int col_dest = 4;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    board.printBoard();

    row_src = 1;   
    col_src = 4;     
    row_dest = 3;    
    col_dest = 4;    
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- pawn push to e5 sucess ----------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 5;    
    row_dest = 4;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------- bishop to 4,2 ----------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 1;    
    row_dest = 2;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n -------- knight from 0,1 to 2,2 ---------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 3;    
    row_dest = 3;
    col_dest = 7;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- queen to 3,7 ---------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 6;    
    row_dest = 2;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------ knight jump to 2,5 -------\r\n";
    board.printBoard();

    board.selectPiece(3,7);
    board.makeMove(3,7,3,4);
    board.printBoard();

    board.selectPiece(0,5);
    board.makeMove(0,5,1,4);
    board.printBoard();

    board.selectPiece(3,4);
    board.makeMove(3,4,3,7);
    board.printBoard();

    board.selectPiece(1,0);
    board.makeMove(1,0,2,0);
    board.printBoard();

    row_src = 3; 
    col_src = 7;    
    row_dest = 1;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    m = board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queen checkmates on 1,5 ------- \r\n";
    board.printBoard();
    cout << endl << board.isCheckmate();
    cout << m.inCheck;
    cout << m.moveGood;
    cout << "\nGraveyard:\n";
    for (auto i: board.graveyard) {
        cout << i << " ";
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
    board.makeMove(row_src, col_src, row_dest, col_dest);
    board.printBoard();

    row_src = 1;   
    col_src = 4;     
    row_dest = 3;    
    col_dest = 4;    
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- pawn push to e5 sucess ----------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 5;    
    row_dest = 4;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------- bishop to 4,2 ----------\r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 1;    
    row_dest = 2;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n -------- knight from 0,1 to 2,2 ---------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 6;    
    row_dest = 5;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------- night to 5,5 ---------\r\n";
    board.printBoard();

    row_src = 1; 
    col_src = 3;    
    row_dest = 3;
    col_dest = 3;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n ------ pawn push to 3,3 -------\r\n";
    board.printBoard();

    row_src = 7; 
    col_src = 4;    
    row_dest = 7;
    col_dest = 6;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ kingside castle ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 2;    
    row_dest = 3;
    col_dest = 5;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ develop bishop ------- \r\n";
    board.printBoard();

    row_src = 6; 
    col_src = 0;    
    row_dest = 5;
    col_dest = 0;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ pawn push 1st col ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 3;    
    row_dest = 1;
    col_dest = 3;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queen up 1 ------- \r\n";
    board.printBoard();

    row_src = 5; 
    col_src = 0;    
    row_dest = 4;
    col_dest = 0;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ pawn push 1st col x2 ------- \r\n";
    board.printBoard();

    row_src = 0; 
    col_src = 4;    
    row_dest = 0;
    col_dest = 2;   
    board.selectPiece(row_src, col_src);
    board.makeMove(row_src, col_src, row_dest, col_dest);
    cout << "\r\n------ queenside castle ------- \r\n";
    board.printBoard();
}

void test_setPiece() {
    chessboard board;
    board.init();
    board.setPiece(1, 6, ChessPieces::W_PAWN);
    board.setPiece(6, 0, ChessPieces::B_PAWN);
    cout << "\r\n-------- board state after setPiece x2 ----------\r\n";
    board.printBoard();
    board.selectPiece(1,6);
    moveRes r = board.makeMove(1,6,0,7);
    cout << r.moveGood;
    cout << r.pawnPromote;

    board.selectPiece(6,0);
    r = board.makeMove(6,0,7,1);
    cout << r.moveGood;
    cout << r.pawnPromote;
    cout << "\r\n--------- board state after makeMoves------------\r\n";
    board.printBoard();
    for (auto i: board.graveyard) {
        cout << i << " ";
    }
}

void test_EP() {
    chessboard board;
    board.init();
    board.selectPiece(6,7);
    board.makeMove(6,7,5,7);
    board.selectPiece(1,3);
    board.makeMove(1,3,3,3);
    board.selectPiece(6,0);  
    board.makeMove(6,0,5,0);
    board.selectPiece(3,3);
    board.makeMove(3,3,4,3);
    board.selectPiece(6,4);
    board.makeMove(6,4,4,4);
    board.selectPiece(4,3);
    moveRes r = board.makeMove(4,3,5,4);
    board.printBoard();
    cout << r.moveGood << endl;
    for (auto i: board.graveyard) {
        cout << i << " ";
    }
}

void test_random() {
    chessboard b;
    b.init();
    // b.selectPiece(6,5);
    // b.makeMove(6,5,5,5);
    // b.selectPiece(1,4);
    // b.makeMove(1,4,2,4);
    // b.selectPiece(6,0);
    // b.makeMove(6,0,5,0);
    // b.selectPiece(0,3);
    // b.makeMove(0,3,4,7);
    // b.selectPiece(5,0);
    // moveRes r = b.makeMove(5,0,4,0);
    b.selectPiece(6,0);
    b.makeMove(6,0,5,0);
    b.selectPiece(1,4);
    b.makeMove(1,4,2,4);
    b.selectPiece(5,0);
    b.makeMove(5,0,4,0);
    b.selectPiece(0,3);
    b.makeMove(0,3,4,7);
    b.selectPiece(6,5);
    moveRes r = b.makeMove(6,5,5,5);
    cout << r.moveGood << endl;
    b.printBoard();
}

void captures() {
    chessboard b;
    b.init();
    // w pawn
    b.selectPiece(6,4);
    b.makeMove(6,4,4,4);
    // b pawn
    b.selectPiece(1,3);
    b.makeMove(1,3,3,3);
    // w knight
    b.selectPiece(7,1);
    b.makeMove(7,1,5,2);
    // b bish
    b.selectPiece(0,2);
    b.makeMove(0,2,3,5);
    // knight captures
    b.selectPiece(5,2);
    b.makeMove(5,2,3,3);
    // bish captures
    b.selectPiece(3,5);
    b.makeMove(3,5,4,4);
    // pawn push
    b.selectPiece(6,3);
    b.makeMove(6,3,5,3);
    // queen takes
    b.selectPiece(0,3);
    b.makeMove(0,3,3,3);
    // w bish up
    b.selectPiece(7,2);
    b.makeMove(7,2,6,3);
    // b knight up
    b.selectPiece(0,1);
    b.makeMove(0,1,2,0);
    // w queen up
    b.selectPiece(7,3);
    b.makeMove(7,3,6,4);
    // b kingside castle
    b.selectPiece(0,4);
    b.makeMove(0,4,0,2);
    // w kingside castle
    b.selectPiece(7,4);
    b.makeMove(7,4,7,2);
    b.printBoard();
}

void test_rookcaps() {
    chessboard b;
    b.init();
    b.selectPiece(6,0);
    b.makeMove(6,0,4,0);
    b.selectPiece(1,1);
    b.makeMove(1,1,3,1);
    b.selectPiece(4,0);
    b.makeMove(4,0,3,1);
    b.selectPiece(1,0);
    b.makeMove(1,0,2,0);
    b.selectPiece(7,0);
    b.makeMove(7,0,2,0);
    b.selectPiece(0,0);
    b.makeMove(0,0,2,0);
    b.selectPiece(3,1);
    b.makeMove(3,1,2,0);
    b.selectPiece(1,7);
    b.makeMove(1,7,2,7);
    b.selectPiece(2,0);
    b.makeMove(2,0,1,0);
    b.selectPiece(2,7);
    b.makeMove(2,7,3,7);
    b.selectPiece(1,0);
    moveRes r = b.makeMove(1,0,0,1);
    cout << "\nr.movevalid: " << r.moveGood;
    cout << "\nr.pawnPromote: " << r.pawnPromote;
    cout << "\nr.inCheck: " << r.inCheck << endl;
    b.printBoard();
}
int main_testboard() {
    //scholarsMate_checkmateTest();
    //castle_test();
    //test_EP();
    //test_random();
    //captures();
    test_rookcaps();
    return 0;
}


