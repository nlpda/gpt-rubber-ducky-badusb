#!/bin/bash

# This script simulates a P4wnP1 A.L.O.A. payload that uses ChatGPT to generate and execute commands.

# Check if a command is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <command>"
  exit 1
fi

USER_COMMAND="$1"
echo "User command: $USER_COMMAND"

# 1. Get the command from ChatGPT
echo "Getting command from ChatGPT..."
CHATGPT_RESPONSE=$(python3 chatgpt_client.py "$USER_COMMAND")
echo "ChatGPT response: $CHATGPT_RESPONSE"

# 2. Parse the command
echo "Parsing command..."
# Use json.dumps to ensure the output is a valid JSON string
PARSED_COMMAND_JSON=$(python3 -c "import sys, json; from command_parser import parse_command; print(json.dumps(parse_command(sys.argv[1])))" "$CHATGPT_RESPONSE")
echo "Parsed command: $PARSED_COMMAND_JSON"

# Extract command type and the command itself
COMMAND_TYPE=$(echo "$PARSED_COMMAND_JSON" | python3 -c "import sys, json; print(json.load(sys.stdin)['type'])")
COMMAND_TO_EXECUTE=$(echo "$PARSED_COMMAND_JSON" | python3 -c "import sys, json; print(json.load(sys.stdin)['command'])")

# 3. Execute the command
echo "Executing command..."
# This is a simulation. In a real P4wnP1 A.L.O.A. environment, this would
# use the built-in tools to execute HID or shell commands based on COMMAND_TYPE.
echo "P4WNP1_EXEC ($COMMAND_TYPE): $COMMAND_TO_EXECUTE"

echo "Assistant task complete."
