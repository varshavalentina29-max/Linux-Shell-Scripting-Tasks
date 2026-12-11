
#!/bin/bash

clear

echo "=============================="
echo "      LIVE LOCATION FINDER"
echo "=============================="

read -p "Enter your username: " username

read -s -p "Enter your password: " password
echo

echo ""
echo "Welcome $username"

read -p "Allow location access? (yes/no): " permission

if [ "$permission" = "yes" ]; then

    echo "Opening Google Maps..."

    firefox "https://www.google.com/maps"

    echo "Please allow location access in Firefox."

elif [ "$permission" = "no" ]; then

    echo "Location permission denied."

else

    echo "Invalid choice."

fi
