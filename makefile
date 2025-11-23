SHELL := /bin/bash

# Define the name of the combined script
TARGET_SCRIPT := core-chooser

# List all dependency files in the correct order for concatenation
DEPENDENCY_FILES := \
    src/utils/base.sh \
	src/startup/startup.sh \
    src/main.sh

# Define installation directory
INSTALL_DIR := /usr/local/bin

.PHONY: all build install clean

all: build install

re-all: clean build install

# Target to clean up generated files
clean:
	@echo "Cleaning up generated files..."
	rm -f $(TARGET_SCRIPT)
	@echo "Clean up complete."
# Target to build the combined script
build: $(TARGET_SCRIPT)

$(TARGET_SCRIPT): $(DEPENDENCY_FILES)
	@echo "Building $(TARGET_SCRIPT)..."
	@echo "#!/bin/bash" > $(TARGET_SCRIPT)
	
	# Concatenate all dependency files, ensuring each is followed by a newline
	for file in $(DEPENDENCY_FILES); do \
		cat "$$file" >> $(TARGET_SCRIPT); \
		echo >> $(TARGET_SCRIPT); \
	done
	
	# Make the combined script executable
	chmod +x $(TARGET_SCRIPT)
	@echo "Successfully built $(TARGET_SCRIPT)"
rebuild: clean build

# Target to install the script
install: build
	@echo "Installing $(TARGET_SCRIPT) to $(INSTALL_DIR)..."
	sudo cp $(TARGET_SCRIPT) $(INSTALL_DIR)/ 
	@echo "Successfully installed $(TARGET_SCRIPT)"
