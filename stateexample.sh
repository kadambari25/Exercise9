#!/bin/bash

STATE_FILE="/var/stateexample/state.txt"

# Create the directory if it doesn't exist
mkdir -p /var/stateexample

# If the file exists, print its contents
if [ -f "$STATE_FILE" ]; then
  echo "Contents of $STATE_FILE:"
  cat "$STATE_FILE"
else
  echo "$STATE_FILE does not exist yet."
fi

# Prompt user to enter a message
echo -n "Enter a message: "
read MESSAGE

# Write the entered message to the file
echo "$MESSAGE" > "$STATE_FILE"

# Print updated contents
echo "Updated contents of $STATE_FILE:"
cat "$STATE_FILE"
