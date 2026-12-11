
#!/bin/bash

echo "==============================================================="
echo "       FILE DOWNLOADER"
echo "==============================================================="

read -p "Enter file URL: " url

if [ -z "$url" ]
then
    echo "URL cannot be empty!"
else
    wget "$url"

    if [ $? -eq 0 ]
    then
        echo "File downloaded successfully!"
    else
        echo "Download failed!"
    fi
fi
