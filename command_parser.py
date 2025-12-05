import json

def parse_command(response: str) -> dict:
    """
    Parses the response from the ChatGPT API and returns a command dictionary.
    """
    # For now, we'll assume the response is a JSON string with the command
    try:
        command = json.loads(response)
    except json.JSONDecodeError:
        # If the response is not a valid JSON, we'll assume it's a direct command
        command = {"type": "shell", "command": response}
    return command


if __name__ == "__main__":
    # Example 1: JSON response
    chatgpt_response_json = '{"type": "hid", "command": "STRING Hello World"}'
    parsed_command_json = parse_command(chatgpt_response_json)
    print(f"Parsed command (JSON): {parsed_command_json}")

    # Example 2: Direct command response
    chatgpt_response_direct = "ls -l"
    parsed_command_direct = parse_command(chatgpt_response_direct)
    print(f"Parsed command (direct): {parsed_command_direct}")
