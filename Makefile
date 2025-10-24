# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source files (adjust these based on your project)
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example - adjust based on your tests)
test: build
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./$(TARGET) < test_input.txt
	# Or run a test executable if you have one
	@echo "Tests completed!"

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean completed!"

# Additional clean target to remove all generated files
distclean: clean
	rm -f *.o *.a *.so

.PHONY: all build test clean distclean