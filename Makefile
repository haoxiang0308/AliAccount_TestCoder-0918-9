# Define variable for executable name
EXECUTABLE_NAME = my_program

# Target to save the executable name to a file with a random name
save_random:
	@echo $(EXECUTABLE_NAME) > $$(mktemp /tmp/exec_name_XXXXXX)

# Default target
.PHONY: save_random