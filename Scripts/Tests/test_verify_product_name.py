"""Scripts/verify-product-name.sh: live files say Immersia, and records keep the earlier name."""
import pathlib
import shutil
import subprocess
import tempfile
import unittest

from support import ROOT


class VerifyProductNameTests(unittest.TestCase):
    def check(self, path, text):
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            (root / "Scripts").mkdir()
            shutil.copy(pathlib.Path(ROOT) / "Scripts/verify-product-name.sh", root / "Scripts")
            file = root / path
            file.parent.mkdir(parents=True, exist_ok=True)
            file.write_text(text)
            subprocess.run(["git", "init", "-q"], cwd=root, check=True)
            subprocess.run(["git", "add", "-A"], cwd=root, check=True)
            return subprocess.run(["sh", "Scripts/verify-product-name.sh"], cwd=root, capture_output=True, text=True)

    def test_the_name_in_use_passes(self):
        self.assertEqual(self.check("App/a.swift", "Immersia immersia IMMERSIA_X\n").returncode, 0)

    def test_the_earlier_name_fails_in_any_case_and_is_shown(self):
        for text in ("Immerse", "com.immerse.x", "IMMERSE_X"):
            result = self.check("App/a.swift", text + "\n")
            self.assertEqual(result.returncode, 1)
            self.assertIn("App/a.swift:1", result.stderr)

    def test_the_earlier_name_in_a_path_fails(self):
        self.assertEqual(self.check("App/Immerse.swift", "x\n").returncode, 1)

    def test_records_and_links_to_the_earlier_address_pass(self):
        self.assertEqual(self.check("Evidence/a.md", "Immerse\n").returncode, 0)
        self.assertEqual(self.check("README.md", "https://github.com/hcho22/Immerse/pull/69\n").returncode, 0)

    def test_a_link_does_not_excuse_the_rest_of_its_line(self):
        self.assertEqual(self.check("README.md", "Immerse: https://github.com/hcho22/Immerse/pull/69\n").returncode, 1)


if __name__ == "__main__":
    unittest.main()
