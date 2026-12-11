
#!/bin/bash

echo "======================================================================"
echo "       FILE ENCRYPTOR         "
echo "======================================================================"

echo "1. Encrypt File"
echo "2. Decrypt File"

read -p "Enter your choice: " choice

if [ "$choice" -eq 1 ]
then
    read -p "Enter file name: " file

    if [ -f "$file" ]
    then
        openssl enc -aes-256-cbc -salt -pbkdf2 -iter 100000 \
        -in "$file" -out "$file.enc"

        echo "File encrypted successfully!"
        echo "Encrypted file: $file.enc"
    else
        echo "File not found!"
    fi

elif [ "$choice" -eq 2 ]
then
    read -p "Enter encrypted file name: " file

    if [ -f "$file" ]
    then
        output="${file%.enc}"

        openssl enc -d -aes-256-cbc -pbkdf2 -iter 100000 \
        -in "$file" -out "$output"

        echo "File decrypted successfully!"
        echo "Decrypted file: $output"
    else
        echo "Encrypted file not found!"
    fi

else
    echo "Invalid choice!"
fi

