import subprocess
import sys
import tomllib
import unittest
from pathlib import Path

SCRIPT = Path(__file__).parents[1] / "dot_codex" / "modify_private_config.toml"


def apply(config: str) -> str:
    return subprocess.run(
        [sys.executable, SCRIPT], input=config, capture_output=True, text=True, check=True
    ).stdout


class CodexConfigTest(unittest.TestCase):
    def test_enables_memories_and_keeps_local_config(self):
        cases = {
            "empty": "",
            "no features": 'model = "m"\n[tui]\nx = true\n[projects."/a"]\ntrust_level = "trusted"\n',
            "other feature": "[features]\nhooks = true\n\n[tui]\nx = true\n",
            "turned off": "[features]\nmemories = false\nhooks = true\n",
        }
        for name, before in cases.items():
            with self.subTest(name):
                after = apply(before)
                parsed, original = tomllib.loads(after), tomllib.loads(before)
                self.assertIs(parsed["features"].pop("memories"), True)
                original.get("features", {}).pop("memories", None)
                for key, value in original.items():
                    self.assertEqual(parsed[key], value)
                self.assertEqual(apply(after), after)


if __name__ == "__main__":
    unittest.main()
