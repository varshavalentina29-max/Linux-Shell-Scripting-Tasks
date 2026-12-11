#!/bin/bash

echo "===== MENU ====="
echo "1. Open Instagram"
echo "2. Get Live Location"

read -p "Enter choice: " choice

case $choice in
  1)
    xdg-open https://www.instagram.com
    ;;
  2)
    xdg-open https://www.google.com/maps
    ;;
  *)
    echo "Invalid choice"
    ;;
esac
