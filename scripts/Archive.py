"""Create or verify a local, reproducible ZIP from a verified preview receipt.

Requires Python 3.10+ with zlib and Node on PATH. Use the same Python/zlib
versions for byte-for-byte comparison. The program never publishes a file.
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath, PureWindowsPath
import re
import subprocess
import zipfile


ROOT = Path(__file__).resolve().parents[1]


def check_receipt(stage: Path) -> dict:
    subprocess.run(
        ["node", "scripts/CheckReceipt.mjs", str(stage)],
        cwd=ROOT, check=True,
    )
    record = json.loads((stage / "receipt.json").read_text(encoding="utf-8"))
    if record["mode"] != "preview":
        raise ValueError("A private rehearsal is never a source package")
    return record


def safe_names(files: list) -> None:
    seen = set()
    for path, _ in files:
        parts = path.split("/")
        if (PurePosixPath(path).is_absolute() or PureWindowsPath(path).drive
                or "\\" in path or ":" in path
                or any(p in {"", ".", "..", ".git", ".lake", ".tools"}
                       or p.endswith((" ", ".")) for p in parts)
                or path.casefold() in seen):
            raise ValueError(f"Unusable archive path {path!r}")
        seen.add(path.casefold())


def member(path: str) -> zipfile.ZipInfo:
    info = zipfile.ZipInfo("PhilLib/" + path, (1980, 1, 1, 0, 0, 0))
    info.create_system = 3
    info.external_attr = 0o100644 << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    return info


def write_archive(target: Path, stage: Path, files: list) -> None:
    # Fail before entering the cleanup scope if another build owns this path.
    output = target.open("xb")
    try:
        with output, zipfile.ZipFile(output, mode="w") as archive:
            for path, digest in files:
                raw = (stage / "Package" / path).read_bytes()
                if hashlib.sha256(raw).hexdigest() != digest:
                    raise ValueError(f"Package bytes differ from the normalized manifest at {path}")
                archive.writestr(member(path), raw, compresslevel=9)
        verify_archive(target, files)
    except BaseException:
        target.unlink(missing_ok=True)
        raise


def verify_archive(target: Path, files: list) -> None:
    with zipfile.ZipFile(target) as archive:
        if archive.comment or archive.namelist() != [member(p).filename for p, _ in files]:
            raise ValueError("Archive comment, path order or membership differs")
        for info, (path, digest) in zip(archive.infolist(), files):
            expected = member(path)
            if (info.date_time != expected.date_time or info.external_attr != expected.external_attr
                    or info.create_system != expected.create_system
                    or info.compress_type != expected.compress_type or info.extra or info.comment):
                raise ValueError(f"Unexpected metadata at {path}")
            if hashlib.sha256(archive.read(info)).hexdigest() != digest:
                raise ValueError(f"Archive content differs at {path}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", type=Path, help="local directory printed by Reproduce.mjs --preview")
    parser.add_argument("--check", action="store_true", help="verify the existing ZIP without writing")
    args = parser.parse_args()
    stage = args.stage.resolve(strict=True)
    record = check_receipt(stage)
    files = record["files"]
    safe_names(files)
    version = json.loads((stage / "Package/docs/Attributions.json").read_text(encoding="utf-8"))["version"]
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+(?:-[A-Za-z0-9.-]+)?", version):
        raise ValueError("Invalid package version")
    target = stage / f"PhilLib-{version}-preview.zip"
    if not args.check:
        write_archive(target, stage, files)
    else:
        verify_archive(target, files)
    digest = hashlib.sha256(target.read_bytes()).hexdigest()
    print(f"Verified {len(files)} archive members in {target}")
    print(f"ZIP SHA-256 {digest}")


if __name__ == "__main__":
    main()
