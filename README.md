# P4wnP1 A.L.O.A. ChatGPT Assistant

This project combines the power of a Raspberry Pi Zero W2 with P4wnP1 A.L.O.A. and the intelligence of ChatGPT to create a powerful assistant that can execute commands on a target computer based on natural language input.

## How it Works

The assistant uses a simple web interface to accept user commands. These commands are then sent to a Python-based web server running on the Raspberry Pi. The server forwards the command to the ChatGPT API, which translates it into an executable command. The command is then executed on the target computer using P4wnP1 A.L.O.A.'s HID emulation capabilities.

## Setup

1.  **Flash P4wnP1 A.L.O.A.:** Flash the P4wnP1 A.L.O.A. image to a microSD card and insert it into your Raspberry Pi Zero W2.
2.  **Configure Wi-Fi:** Set the `WIFI_SSID` and `WIFI_PASSPHRASE` environment variables and run the `p4wnp1_setup.sh` script to configure the Wi-Fi connection.
3.  **Set the OpenAI API Key:** Set the `OPENAI_API_KEY` environment variable to your OpenAI API key.
4.  **Install Dependencies:** Install the required Python packages by running `pip install -r requirements.txt`.
5.  **Start the Server:** Start the web server by running `python3 server.py`.
6.  **Access the UI:** Open a web browser and navigate to `http://<your-pi-ip>:8000` to access the assistant's user interface.

## Security Warning

**This project is a proof-of-concept and should be used with extreme caution.** Executing AI-generated commands on a computer without user confirmation is inherently dangerous and can have unintended consequences. Use this project at your own risk and only in a controlled environment.
