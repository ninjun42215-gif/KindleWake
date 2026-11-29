#!/usr/bin/env python3
"""Validate the original Chronicle of Houses icon atlas and its UI mapping."""

from pathlib import Path
import re
import xml.etree.ElementTree as ET

PROJECT = Path(__file__).resolve().parents[1]
SVG_PATH = PROJECT / "assets/art/ui/chronicle_section_icons.svg"
SCRIPT_PATH = PROJECT / "scripts/ui/chronicle_house_scene.gd"

EXPECTED = {
    "THE FAMILY": 0,
    "RECORD A CHILD": 1,
    "MARRIAGE AND HOUSEHOLD": 2,
    "CHARACTER TRAITS": 3,
    "TITLES AND SUCCESSION": 4,
    "EDUCATION AND GUARDIANSHIP": 5,
    "ADOPTION": 6,
    "HOUSEHOLD COUNCIL": 7,
    "TITLE CLAIMS": 8,
    "INTER-HOUSE DIPLOMACY": 9,
    "DOMAIN STEWARDSHIP": 10,
    "PASSAGE OF YEARS": 11,
}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise SystemExit(f"FAIL: {message}")


def main() -> None:
    root = ET.parse(SVG_PATH).getroot()
    require(root.tag.endswith("svg"), "atlas root must be SVG")
    require(root.attrib.get("width") == "384" and root.attrib.get("height") == "32",
            "atlas must remain 384x32")
    require(root.attrib.get("viewBox") == "0 0 384 32", "atlas viewBox must match source dimensions")

    groups = [node for node in root.iter() if node.tag.endswith("g") and node.attrib.get("id")]
    ids = [node.attrib["id"] for node in groups]
    expected_ids = [
        "family", "child", "marriage", "traits", "titles", "education",
        "adoption", "council", "claims", "diplomacy", "domain", "years",
    ]
    require(ids == expected_ids, "the twelve icon cells must remain ordered and uniquely named")
    for group_id, group in zip(expected_ids, groups):
        require(any(child.tag.endswith(("path", "circle", "rect", "line", "polyline"))
                    for child in group), f"icon cell {group_id} has no vector geometry")
    for node in root.iter():
        require(not node.tag.endswith(("image", "script", "text")),
                "atlas must contain only original vector geometry")
        for key, value in node.attrib.items():
            require(not key.endswith("href") and not value.startswith(("http://", "https://", "data:")),
                    "atlas must not reference external or embedded resources")
    print("PASS: twelve original vector cells, ordered and self-contained")

    script = SCRIPT_PATH.read_text(encoding="utf-8")
    mapping_match = re.search(
        r"const CHRONICLE_SECTION_ICON_INDEX\s*:?=\s*\{(.*?)\}",
        script,
        flags=re.DOTALL,
    )
    require(mapping_match is not None, "section icon mapping constant is missing")
    mapping = {
        label: int(index)
        for label, index in re.findall(r'"([^"]+)"\s*:\s*(\d+)', mapping_match.group(1))
    }
    require(mapping == EXPECTED, "section labels must map one-to-one to the twelve atlas cells")
    require('preload("res://assets/art/ui/chronicle_section_icons.svg")' in script,
            "runtime must preload the authored atlas")
    require("icon.region_rect = Rect2(float(icon_index) * 32.0, 0.0, 32.0, 32.0)" in script,
            "runtime atlas region must stay aligned to 32px cells")
    require("PremiumUITheme.apply_button(picker)" in script and
            "PremiumUITheme.apply_button(button)" in script,
            "pickers and action buttons must use the shared mobile theme")
    require("compact_layout = viewport_size.x < 900.0 or viewport_size.y < 560.0" in script,
            "portrait and narrow landscape layouts must use compact spacing")
    section_labels = re.findall(r'_section\(col,\s*"([^"]+)"\)', script)
    require(section_labels == list(EXPECTED.keys()),
            "all twelve rendered sections must match the icon map in order")
    print("PASS: all twelve Chronicle sections are mapped to runtime atlas regions")
    print("PASS: responsive spacing and shared touch-control styling are present")


if __name__ == "__main__":
    main()
