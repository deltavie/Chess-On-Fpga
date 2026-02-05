CXX = g++
CXXFLAGS = -Wall -std=c++11 -g
TARGET = test_chess
OBJS = chessboard.o test_board.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)

chessboard.o: chessboard.cpp chessboard.h
	$(CXX) $(CXXFLAGS) -c chessboard.cpp

test_board.o: test_board.cpp chessboard.h
	$(CXX) $(CXXFLAGS) -c test_board.cpp

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(OBJS) *~ *.bak