#!/bin/bash

while true
do
    echo "======================"
    echo "      USER MANAGER"
    echo "======================"
    echo "1. Create New User"
    echo "2. Delete User"
    echo "3. List All Users"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter username: " username
            sudo useradd -m "$username"
            echo "User created successfully!"
            ;;

        2)
            read -p "Enter username to delete: " username
            sudo userdel -r "$username"
            echo "User deleted successfully!"
            ;;

        3)
            echo "List of users:"
            getent passwd | cut -d: -f1
            ;;

        4)
            echo "Exiting..."
            exit
            ;;

        *)
            echo "Invalid choice!"
            ;;

    esac
done

