#!/usr/bin/env python3
"""Stage the original vectors with the filenames used by the testbenches."""

import hashlib
from pathlib import Path


def main():
    root = Path(__file__).resolve().parents[1]
    for lab, source, filename in [("average-filter", "lenna.hex", "lenna.txt"), ("median-filter", "noise.hex", "noise.txt"), ("image-simulator", "lenna.hex", "lenna.txt")]:
        target = root / "build" / lab / filename
        data = (root / "data" / source).read_bytes()
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists():
            if target.read_bytes() != data:
                raise SystemExit(f"Existing input differs; left unchanged: {target}")
        else:
            target.write_bytes(data)
        print(f"{target.relative_to(root)}  sha256={hashlib.sha256(data).hexdigest()}")


if __name__ == "__main__":
    main()
