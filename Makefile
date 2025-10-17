# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRC_DIR = src

# Build directory
BUILD_DIR = build

# Test directory
TEST_DIR = test

# Executable name
TARGET = main

# Source files
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Test source files
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)

# Test object files
TEST_OBJECTS = $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(BUILD_DIR)/%_test.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR)/$(TARGET): $(OBJECTS)
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(OBJECTS) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build
	@echo "Running tests..."
	@if [ -n "$(TEST_SOURCES)" ]; then \
		for test_file in $(TEST_SOURCES); do \
			test_name=$$(basename $$test_file .cpp); \
			test_obj=$(BUILD_DIR)/$$test_name.o; \
			test_exe=$(BUILD_DIR)/$$test_name; \
			echo "Compiling test $$test_file..."; \
			$(CXX) $(CXXFLAGS) -c $$test_file -o $$test_obj; \
			$(CXX) $(CXXFLAGS) $$test_obj $(OBJECTS) -o $$test_exe; \
			echo "Running test $$test_exe..."; \
			$$test_exe; \
		done \
	; else \
		echo "No test files found in $(TEST_DIR)"; \
	fi

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)
	@echo "Build directory cleaned."

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all     - Build the project (default)"
	@echo "  build   - Build the project"
	@echo "  test    - Run tests"
	@echo "  clean   - Remove build artifacts"
	@echo "  help    - Show this help message"