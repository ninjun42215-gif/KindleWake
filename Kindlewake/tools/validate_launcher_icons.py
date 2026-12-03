#!/usr/bin/env python3
"""Validate launcher SVG sources, generated PNGs and Godot Android references."""
from pathlib import Path
import re
import struct
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
ICON_DIR = ROOT / "assets" / "icons"
SVG_EXPECTED = {
    "icon.svg": (512, 512),
    "icon_main_192.svg": (192, 192),
    "icon_foreground.svg": (432, 432),
    "icon_background.svg": (432, 432),
}
PNG_EXPECTED = {
    "icon.png": (512, 512),
    "icon_main_192.png": (192, 192),
    "icon_fg_432.png": (432, 432),
    "icon_bg_432.png": (432, 432),
}
FORBIDDEN = {"image", "script", "foreignObject", "filter"}


def local_name(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def validate_svg(name: str, size: tuple[int, int]) -> None:
    path = ICON_DIR / name
    if not path.is_file():
        raise SystemExit(f"FAIL: missing {path.relative_to(ROOT)}")
    if path.stat().st_size > 24_000:
        raise SystemExit(f"FAIL: {name} exceeds 24 KiB source budget")
    root = ET.parse(path).getroot()
    if local_name(root.tag) != "svg":
        raise SystemExit(f"FAIL: {name} root is not SVG")
    width = int(float(root.attrib.get("width", "0")))
    height = int(float(root.attrib.get("height", "0")))
    if (width, height) != size:
        raise SystemExit(f"FAIL: {name} dimensions {(width, height)} != {size}")
    view_box = re.sub(r"[, ]+", " ", root.attrib.get("viewBox", "").strip())
    if view_box not in {"0 0 512 512", "0 0 432 432"}:
        raise SystemExit(f"FAIL: {name} has unexpected viewBox {view_box!r}")
    for node in root.iter():
        tag = local_name(node.tag)
        if tag in FORBIDDEN:
            raise SystemExit(f"FAIL: {name} contains unsupported {tag}")
        for key, value in node.attrib.items():
            if local_name(key) in {"href", "src"} and not value.startswith("#"):
                raise SystemExit(f"FAIL: {name} has external resource {value!r}")
    print(f"PASS: {name} SVG ({width}x{height}, {path.stat().st_size} bytes)")


def validate_png(name: str, size: tuple[int, int]) -> None:
    path = ICON_DIR / name
    if not path.is_file():
        raise SystemExit(f"FAIL: generated Android PNG is missing: {name}")
    data = path.read_bytes()
    if len(data) < 33 or data[:8] != bytes((137, 80, 78, 71, 13, 10, 26, 10)):
        raise SystemExit(f"FAIL: {name} is not a valid PNG")
    if data[12:16] != b"IHDR":
        raise SystemExit(f"FAIL: {name} has no PNG IHDR header")
    width, height = struct.unpack(">II", data[16:24])
    if (width, height) != size:
        raise SystemExit(f"FAIL: {name} dimensions {(width, height)} != {size}")
    if len(data) > 2_000_000:
        raise SystemExit(f"FAIL: {name} exceeds 2 MB")
    print(f"PASS: {name} PNG ({width}x{height}, {len(data)} bytes)")


def main() -> None:
    for name, size in SVG_EXPECTED.items():
        validate_svg(name, size)
    for name, size in PNG_EXPECTED.items():
        validate_png(name, size)

    project = (ROOT / "project.godot").read_text(encoding="utf-8")
    presets = (ROOT / "export_presets.cfg").read_text(encoding="utf-8")
    refs = {
        "project.godot": 'config/icon="res://assets/icons/icon.svg"',
        "main launcher": 'launcher_icons/main_192x192="res://assets/icons/icon_main_192.png"',
        "adaptive foreground": 'launcher_icons/adaptive_foreground_432x432="res://assets/icons/icon_fg_432.png"',
        "adaptive background": 'launcher_icons/adaptive_background_432x432="res://assets/icons/icon_bg_432.png"',
    }
    if refs["project.godot"] not in project:
        raise SystemExit("FAIL: project.godot icon reference is not updated")
    for label in ("main launcher", "adaptive foreground", "adaptive background"):
        if refs[label] not in presets:
            raise SystemExit(f"FAIL: Android {label} reference is not PNG-compatible")
    print("PASS: Godot project and Android launcher icon references")
    print("PASS: generated PNG dimensions and 2 MB per-file budget")
    print("PASS: no external image/font/script/filter dependencies")


if __name__ == "__main__":
    main()
