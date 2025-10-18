# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test executable name
TEST_TARGET = run_tests

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
$(TEST_TARGET): test.cpp $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TEST_TARGET) test.cpp $(OBJECTS)

test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

# Phony targets
.PHONY: build test clean all

all: build