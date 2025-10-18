#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /home/user/documents /backups"
        exit 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="."
    fi
    
    # Validate source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination base directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp for backup folder
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_folder="${dest_base}/backup_${timestamp}"
    
    # Create the backup folder
    mkdir -p "$backup_folder"
    
    # Get the basename of the source directory for the backup name
    dir_name=$(basename "$source_dir")
    backup_path="${backup_folder}/${dir_name}"
    
    echo "Backing up '$source_dir' to '$backup_path'..."
    
    # Perform the copy operation
    cp -r "$source_dir" "$backup_folder/"
    
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully!"
        echo "Backup location: $backup_path"
    else
        echo "Error: Backup failed."
        exit 1
    fi
}

# Call the function with provided arguments
backup_directory "$1" "$2"