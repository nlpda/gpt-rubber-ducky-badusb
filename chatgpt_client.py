import sys
import os
from openai import OpenAI

# Get the API key from an environment variable
api_key = os.environ.get("OPENAI_API_KEY")
if not api_key:
    raise ValueError("OPENAI_API_KEY environment variable not set")

client = OpenAI(api_key=api_key)


def ask_chatgpt(question: str) -> str:
    """
    Sends a question to the ChatGPT API and returns the response.
    """
    try:
        completion = client.chat.completions.create(
            model="gpt-3.5-turbo",
            messages=[
                {"role": "system", "content": "You are a helpful assistant that provides commands to be run on a computer. Respond with only the command to be executed."},
                {"role": "user", "content": question}
            ]
        )
        return completion.choices[0].message.content
    except Exception as e:
        return f"An error occurred: {e}"


if __name__ == "__main__":
    if len(sys.argv) > 1:
        user_input = " ".join(sys.argv[1:])
        response = ask_chatgpt(user_input)
        print(response)
    else:
        print("Please provide a command as an argument.")
