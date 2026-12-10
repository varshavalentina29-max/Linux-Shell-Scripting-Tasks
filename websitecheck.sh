#!/bin/bash

echo "======================"
echo "     WEBSITE CHECKER"
echo "======================"

read -p "Enter website name: " website

echo "Checking website..."

result=$(curl -L -s -o /dev/null \
-w "%{http_code} %{time_total}" \
--connect-timeout 10 "https://$website")

if [ $? -eq 0 ]
then
    code=$(echo "$result" | awk '{print $1}')
    time=$(echo "$result" | awk '{print $2}')

    if [ "$code" -ge 200 ] && [ "$code" -lt 400 ]
    then
        echo "Website Status: ONLINE"
    else
        echo "Website Status: NOT SUCCESSFUL"
    fi

    echo "Response Code: $code"
    echo "Response Time: $time seconds"
else
    echo "Website Status: OFFLINE or unreachable"
fi

