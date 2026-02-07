#!/bin/bash

# stress-ng installation check
if ! command -v stress-ng &> /dev/null
then
    echo "stress-ng could not be found."
    echo "Attempting to install it..."
    sudo apt-get update && sudo apt-get install -y stress-ng
else
    echo "stress-ng is already installed."
fi

DURATION="60s" # Stress Duration 
LOAD="80" # Target CPU Load 

echo "------------------------------------------------"
echo "Starting CPU stress test..."
echo "Target Load: $LOAD%"
echo "Duration:    $DURATION"
echo "------------------------------------------------"
echo "Press Ctrl+C to stop manually."

# Run stress-ng
# --cpu 0:      Use all available CPU cores
# --cpu-load:   Target specific % load
# --timeout:    Stop after set time
stress-ng --cpu 0 --cpu-load $LOAD --timeout $DURATION --metrics-brief

echo "------------------------------------------------"
echo "Stress test complete."
