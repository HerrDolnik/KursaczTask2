CXX = g++
CXXFLAGS = -Iinclude -Wall -Wextra -std=c++17

SRC_DIR = src
OBJ_DIR = build
BIN_DIR = bin

OBJS = $(OBJ_DIR)/calculator.o $(OBJ_DIR)/main.o
LIB = $(BIN_DIR)/libcalc.a
EXEC = $(BIN_DIR)/app

all: $(EXEC)

$(EXEC): $(LIB)
	$(CXX) $(CXXFLAGS) $(SRC_DIR)/main.cpp -L$(BIN_DIR) -lcalc -o $@

$(LIB): $(OBJ_DIR)/calculator.o
	ar rcs $@ $^

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
	mkdir -p $(OBJ_DIR)
	mkdir -p $(BIN_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)

.PHONY: all clean
