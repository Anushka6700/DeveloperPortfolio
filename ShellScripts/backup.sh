#!/bin/bash

# Author: Anushka Khatana

if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

folder="$1"

if [ ! -d "$folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

tar -czf "$backup_file" -C "$(dirname "$folder")" "$(basename "$folder")"

if [ $? -eq 0 ]; then
    size=$(du -h "$backup_file" | cut -f1)

    echo "Backup created successfully!"
    echo "File: $backup_file"
    echo "Size: $size"

    echo "[$timestamp] Backup created: $backup_file | Size: $size" >> "$backup_dir/backup.log"
else
    echo "Error: Backup failed."
    exit 1
fi
