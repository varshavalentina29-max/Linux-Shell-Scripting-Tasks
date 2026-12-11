
#!/bin/bash

echo "=========================================================================="
echo "       WIFI NETWORK VIEWER"
echo "=========================================================================="

echo ""
echo "Previously Saved WiFi Networks:"
echo ""

nmcli -t -f NAME,TYPE connection show | while IFS=: read -r name type
do
    if [[ "$type" == *wifi* || "$type" == *wireless* ]]
    then
        echo "Network Name: $name"
    fi
done

echo ""
echo "Listing completed!"

