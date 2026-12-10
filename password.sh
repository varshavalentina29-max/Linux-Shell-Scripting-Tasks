#!/bin/bash

echo "======================"
echo "   PASSWORD GENERATOR"
echo "======================"

read -p "Enter password length: " length

if ! [[ "$length" =~ ^[0-9]+$ ]] || [ "$length" -lt 8 ] || [ "$length" -gt 128 ]; then
    echo "Please enter a number between 8 and 128."
    exit 1
fi

password=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c "$length")

echo "Your generated password is:"
echo "$password"


