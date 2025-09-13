#!/bin/bash
# Basic message reader from text file
# Press Enter for next message

SCRIPT_DIR="$(dirname "$(realpath "$0")")"
MESSAGES_FILE="$SCRIPT_DIR/messages.txt"

# Check messages file
if [ ! -f "$MESSAGES_FILE" ]; then
    echo "Error: $MESSAGES_FILE not found!"
    exit 1
fi

# Load messages into an array
mapfile -t MESSAGES < "$MESSAGES_FILE"

# Loop through messages
for MSG in "${MESSAGES[@]}"; do
    echo
    echo "$MSG"
    echo
    read -p "Press Enter for the next message…" _
done

echo "End of messages."
