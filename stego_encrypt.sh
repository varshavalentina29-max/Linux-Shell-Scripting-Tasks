#!/bin/bash

# Image Steganography + Encryption

IMAGE="$1"
MESSAGE="hello this is the secret message which is written in this image by deva"
OUTPUT="secret.jpg"
PASSWORD="MySecret123"

if [ -z "$IMAGE" ]; then
    echo "Usage: ./stego_encrypt.sh pic.jpg"
    exit 1
fi

if [ ! -f "$IMAGE" ]; then
    echo "Error: Image file not found!"
    exit 1
fi

# Create message file
echo -n "$MESSAGE" > message.txt

# Embed and encrypt message inside image
steghide embed \
    -cf "$IMAGE" \
    -ef message.txt \
    -sf "$OUTPUT" \
    -p "$PASSWORD"

if [ $? -eq 0 ]; then
    echo "Message encrypted and hidden successfully!"
    echo "Output image: $OUTPUT"
else
    echo "Steganography failed!"
fi

# Clean up
rm -f message.txt
