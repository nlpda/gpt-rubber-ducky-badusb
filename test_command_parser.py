import unittest
from command_parser import parse_command

class TestCommandParser(unittest.TestCase):

    def test_parse_json_command(self):
        response = '{"type": "hid", "command": "STRING Hello World"}'
        expected = {"type": "hid", "command": "STRING Hello World"}
        self.assertEqual(parse_command(response), expected)

    def test_parse_direct_command(self):
        response = "ls -l"
        expected = {"type": "shell", "command": "ls -l"}
        self.assertEqual(parse_command(response), expected)

if __name__ == '__main__':
    unittest.main()
