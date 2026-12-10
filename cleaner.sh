#!/bin/bash

echo "======================"
echo "      DISK CLEANER"
echo "======================"

echo "Searching for files bigger than 100MB..."

find "$HOME" -type f -size +100M -print0 |
while IFS= read -r -d '' file
do
    echo ""
    echo "File found: $file"

    read -p "Do you want to delete this file? (y/n): " choice

    if [[ "$choice" == "y" || "$choice" == "Y" ]]
    then
        rm -- "$file"
        echo "File deleted!"
    else
        echo "File skipped!"
    fi
done

echo "Disk cleaning completed!"







