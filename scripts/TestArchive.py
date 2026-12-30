"""Exercise the local preview ZIP workflow with tiny temporary packages.

Run with python -B scripts/TestArchive.py. The Node receipt verifier is mocked.
The archive, filesystem, byte comparisons and CLI argument handling are real.
"""

from contextlib import redirect_stdout
import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import zipfile

if __package__:
    from . import Archive
else:
    import Archive


class TestArchive(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.stage = Path(folder.name).resolve()
        self.package = self.stage / "Package"
        self.target = self.stage / "PhilLib-0.3.0-dev-preview.zip"
        self.data = {
            "PhilLib.lean": "-- A → B\n".encode("utf-8"),
            "docs/Attributions.json": b'{"version":"0.3.0-dev"}\n',
        }
        for name, data in self.data.items():
            path = self.package / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.files = [[name, hashlib.sha256(data).hexdigest()]
                      for name, data in self.data.items()]
        self.receipt()
        verifier = patch.object(Archive.subprocess, "run", autospec=True)
        self.verify_receipt = verifier.start()
        self.addCleanup(verifier.stop)

    def receipt(self, mode="preview"):
        record = {"mode": mode, "files": self.files}
        (self.stage / "receipt.json").write_text(json.dumps(record), encoding="utf-8")

    def cli(self, *options):
        output = io.StringIO()
        argv = ["Archive.py", str(self.stage), *options]
        with patch.object(sys, "argv", argv), redirect_stdout(output):
            Archive.main()
        return output.getvalue()

    def test_repeatable_zip_and_read_only_check(self):
        report = self.cli()
        original = self.target.read_bytes()
        self.assertIn("ZIP SHA-256 " + hashlib.sha256(original).hexdigest(), report)
        with zipfile.ZipFile(self.target) as archive:
            self.assertEqual(archive.comment, b"")
            self.assertEqual(archive.namelist(), ["PhilLib/" + n for n in self.data])
            for name, expected in self.data.items():
                info = archive.getinfo("PhilLib/" + name)
                self.assertEqual(archive.read(info), expected)
                self.assertEqual(info.date_time, (1980, 1, 1, 0, 0, 0))
                self.assertEqual(info.create_system, 3)
                self.assertEqual(info.external_attr, 0o100644 << 16)
                self.assertEqual(info.compress_type, zipfile.ZIP_DEFLATED)
                self.assertEqual((info.extra, info.comment), (b"", b""))

        # Packaging must ignore local checkout timestamps and output filenames.
        os.utime(self.package / "PhilLib.lean", (946684800, 946684800))
        second = self.stage / "second.zip"
        Archive.write_archive(second, self.stage, self.files)
        self.assertEqual(second.read_bytes(), original)
        self.assertEqual(self.cli("--check"), report)
        self.assertEqual(self.target.read_bytes(), original)
        self.assertEqual(self.verify_receipt.call_count, 2)

    def test_invalid_names(self):
        Archive.safe_names([[".gitignore", ""], ["PhilLib/Logic.lean", ""]])
        for name in ("", "/root", "C:/root", "C:relative", "file:stream", "a\\b",
                     ".", "../file", "a/../b", "a/./b", "a//b", "a/", "a./b",
                     "a /b", "a/.git/config", ".tools/tool", ".lake/build"):
            with self.subTest(name=name), self.assertRaises(ValueError):
                Archive.safe_names([[name, ""]])
        with self.assertRaises(ValueError):
            Archive.safe_names([["README.md", ""], ["readme.md", ""]])

    def test_cli_rejects_invalid_manifest_before_creating_zip(self):
        self.files.append(["../unexpected", ""])
        self.receipt()
        with self.assertRaisesRegex(ValueError, "Unusable archive path"):
            self.cli()
        self.assertFalse(self.target.exists())

    def test_invalid_version(self):
        (self.package / "docs/Attributions.json").write_bytes(b'{"version":"0.3.0/bad"}')
        with self.assertRaisesRegex(ValueError, "Invalid package version"):
            self.cli()
        self.assertEqual(list(self.stage.glob("*.zip")), [])

    def test_private_receipt_even_if_verifier_succeeds(self):
        self.receipt("private")
        with self.assertRaisesRegex(ValueError, "private"):
            self.cli()
        self.verify_receipt.assert_called_once_with(
            ["node", "scripts/CheckReceipt.mjs", str(self.stage)],
            cwd=Archive.ROOT, check=True,
        )
        self.assertFalse(self.target.exists())

    def test_failed_verifier_blocks_packaging(self):
        self.verify_receipt.side_effect = subprocess.CalledProcessError(1, "node")
        with self.assertRaises(subprocess.CalledProcessError):
            self.cli()
        self.assertFalse(self.target.exists())

    def test_refuses_to_replace_or_remove_an_existing_file(self):
        self.target.write_bytes(b"unrelated bytes")
        with self.assertRaises(FileExistsError):
            self.cli()
        self.assertEqual(self.target.read_bytes(), b"unrelated bytes")

    def test_manifest_mismatch_removes_partial_archive(self):
        # The writer sees the second entry's changed line endings after writing the first.
        path = self.package / "docs/Attributions.json"
        path.write_bytes(path.read_bytes().replace(b"\n", b"\r\n"))
        with self.assertRaisesRegex(ValueError, "Package bytes differ"):
            self.cli()
        self.assertFalse(self.target.exists())

    def test_interruption_during_final_verification_removes_archive(self):
        with patch.object(Archive, "verify_archive", side_effect=KeyboardInterrupt):
            with self.assertRaises(KeyboardInterrupt):
                self.cli()
        self.assertFalse(self.target.exists())

    def altered_zip(self, *, names=None, archive_comment=b"", content=None, **metadata):
        # Recompress to give altered content a valid CRC. Apply individual
        # content and metadata changes to the first member only.
        with zipfile.ZipFile(self.target, "w") as archive:
            archive.comment = archive_comment
            for i, name in enumerate(names if names is not None else self.data):
                info = Archive.member(name)
                data = self.data[name]
                if i == 0:
                    for key, value in metadata.items():
                        setattr(info, key, value)
                    if content is not None:
                        data = content
                archive.writestr(info, data, compresslevel=9)

    def test_check_detects_content_tampering_without_repair(self):
        self.altered_zip(content=b"-- altered\n")
        changed = self.target.read_bytes()
        with self.assertRaisesRegex(ValueError, "Archive content differs"):
            self.cli("--check")
        self.assertEqual(self.target.read_bytes(), changed)

    def test_order_membership_and_archive_comment(self):
        for change in ({"names": list(reversed(self.data))},
                       {"names": ["PhilLib.lean"]}, {"archive_comment": b"extra"}):
            with self.subTest(change=change):
                self.altered_zip(**change)
                with self.assertRaisesRegex(ValueError, "membership differs"):
                    self.cli("--check")

    def test_rejects_changed_member_metadata(self):
        for key, value in (("date_time", (2000, 1, 1, 0, 0, 0)),
                           ("create_system", 0), ("external_attr", 0o100755 << 16),
                           ("compress_type", zipfile.ZIP_STORED),
                           ("extra", b"\xfe\xca\x00\x00"), ("comment", b"member")):
            with self.subTest(key=key):
                self.altered_zip(**{key: value})
                with self.assertRaisesRegex(ValueError, "Unexpected metadata"):
                    self.cli("--check")


if __name__ == "__main__":
    unittest.main()
