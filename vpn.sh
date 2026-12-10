#!/bin/bash

while true
do
    echo "======================"
    echo "       VPN MENU"
    echo "======================"
    echo "1. Connect VPN"
    echo "2. Disconnect VPN"
    echo "3. Show My IP"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            sudo wg-quick up wg0
            ;;

        2)
            sudo wg-quick down wg0
            ;;

        3)
            echo "Your Public IP:"
            curl -s https://api.ipify.org
            echo
            ;;

        4)
            echo "Exiting VPN Menu..."
            exit
            ;;

        *)
            echo "Invalid choice!"
            ;;

    esac
done
