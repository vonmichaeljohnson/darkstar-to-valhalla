#!/usr/bin/env python3
"""Regression: 0x028 / 0x0FA / 0x0FB must reject invalid container IDs before getStorage()."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SRC = ROOT / "src" / "map" / "packet_system.cpp"


def extract(name: str, src: str) -> str:
    marker = f"void {name}("
    start = src.find(marker)
    if start < 0:
        raise SystemExit(f"missing {marker}")
    i = src.find("{", start)
    depth = 0
    for j in range(i, len(src)):
        if src[j] == "{":
            depth += 1
        elif src[j] == "}":
            depth -= 1
            if depth == 0:
                return src[start : j + 1]
    raise SystemExit(f"unbalanced {name}")


def main() -> int:
    src = SRC.read_text(encoding="utf-8", errors="replace")
    # 0x029 is the established pattern.
    ref = extract("SmallPacket0x029", src)
    if "MAX_CONTAINER_ID" not in ref:
        print("FAIL: SmallPacket0x029 lost its MAX_CONTAINER_ID guard")
        return 1

    for name in ("SmallPacket0x028", "SmallPacket0x0FA", "SmallPacket0x0FB"):
        body = extract(name, src)
        if "MAX_CONTAINER_ID" not in body:
            print(f"FAIL: {name} missing MAX_CONTAINER_ID guard")
            return 1
        # Guard must appear before the first real getStorage call (ignore comments).
        g = body.find("MAX_CONTAINER_ID")
        s = body.find("->getStorage(")
        if s < 0 or g < 0 or g > s:
            print(f"FAIL: {name} must check MAX_CONTAINER_ID before ->getStorage()")
            return 1
        if not re.search(r"return\s*;", body[g:s]):
            print(f"FAIL: {name} must return after invalid container check")
            return 1
        print(f"PASS: {name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
