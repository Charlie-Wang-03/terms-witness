import contextlib
import io
import unittest
from unittest.mock import patch
from termswitness import cli


class CliTests(unittest.TestCase):
    def test_unknown_command_has_argument_error(self):
        with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as caught:
            cli.main(["not-a-command"])
        self.assertEqual(caught.exception.code, 2)

    def test_doctor_rejects_wrong_python(self):
        with patch.object(cli.platform, "python_version", return_value="3.11.9"), contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(cli.doctor(), 4)


if __name__ == "__main__":
    unittest.main()
