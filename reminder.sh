#!/bin/bash
echo "What should I remind you?"
read msg
echo "After how many seconds?"
read sec
echo "Okay! I will remind you in $sec seconds..."
sleep $sec
echo "REMINDER: $msg"


