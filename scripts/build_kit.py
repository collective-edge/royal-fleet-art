#!/usr/bin/env python3
"""
Royal Ambulance Fleet Art — Team-Ready Design Kit Packager

Builds a clean, self-contained, zero-broken-link design & engineering kit at:
  - /Users/jacob/collective-edge/royal-fleet-art/dist/Royal-Fleet-Design-Kit/
and optionally mirrors it to:
  - /Users/jacob/Desktop/Royal-Fleet-Design-Kit/  (pass --desktop)

Folder structure (for designers, Figma/Keynote, web, iOS/Android & HMI engineers):
  01-Type-3-Old-Box-Legacy-ALS/
  02-Type-3-CCT-All-Purple-Box/
  03-Type-3-NICU-Stork-Box/
  04-Type-2-BLS-Van/
  05-UCSF-Peds-CCT-Box/
  06-Event-Medical-and-Playa/
  07-Equipment-Badges/
  08-Map-Pins-and-Thumbs/
  09-QA-Contact-Sheets/
  cutouts/        (exact mirror so showcase.html & prototypes/ relative links work 1:1!)
  previews/       (exact mirror for showcase.html QA sheet links)
  spec/           (full Rivian-grade design spec + tokens.json + tokens.css + hotspots.json)
  prototypes/     (incab-hmi.html & mobile-app.html)
  docs/           (ASSET-QA-REPORT.md)
  showcase.html
  HANDOFF.md
  README.md
"""

import argparse
import json
import shutil
import sys
from pathlib import Path

ROOT = Path("/Users/jacob/collective-edge/royal-fleet-art")
DEFAULT_DIST = ROOT / "dist" / "Royal-Fleet-Design-Kit"
DEFAULT_DESKTOP = Path("/Users/jacob/Desktop/Royal-Fleet-Design-Kit")

FLEET_BUCKETS = {
    "01-Type-3-Old-Box-Legacy-ALS": {
        "hero": [
            "RoyalBoxFront34.png",
            "RoyalBoxSideProfile.png",
            "RoyalBoxMechanicalXRay.png",
            "RoyalBoxRear34.png",
            "RoyalBoxRear34DoorsOpen.png",
            "RoyalBoxTopDown.png",
            "RoyalBoxCabinTopDown.png",
        ],
        "pins": [
            "RoyalBoxTopDown_pin.png",
            "RoyalBoxFront34_thumb.png",
        ],
    },
    "02-Type-3-CCT-All-Purple-Box": {
        "hero": [
            "RoyalCCTBoxFront34.png",
            "RoyalCCTBoxSideProfile.png",
            "RoyalCCTBoxRear34.png",
            "RoyalCCTBoxRear34DoorsOpen.png",
            "RoyalCCTBoxTopDown.png",
            "RoyalCCTBoxCabinTopDown.png",
        ],
        "pins": [
            "RoyalCCTBoxTopDown_pin.png",
            "RoyalCCTBoxFront34_thumb.png",
        ],
    },
    "03-Type-3-NICU-Stork-Box": {
        "hero": [
            "RoyalNICUFront34.png",
            "RoyalNICUSideProfile.png",
            "RoyalNICURear34.png",
            "RoyalNICURear34DoorsOpen.png",
            "RoyalNICUTopDown.png",
            "RoyalNICUCabinTopDown.png",
        ],
        "pins": [
            "RoyalNICUTopDown_pin.png",
            "RoyalNICUFront34_thumb.png",
        ],
    },
    "04-Type-2-BLS-Van": {
        "hero": [
            "RoyalVanFront34.png",
            "RoyalVanSideProfile.png",
            "RoyalVanMechanicalXRay.png",
            "RoyalVanRear34.png",
            "RoyalVanRear34DoorsOpen.png",
            "RoyalVanTopDown.png",
            "RoyalVanCabinTopDown.png",
        ],
        "pins": [
            "RoyalVanTopDown_pin.png",
            "RoyalVanFront34_thumb.png",
        ],
    },
    "05-UCSF-Peds-CCT-Box": {
        "hero": [
            "RoyalUCSFFront34.png",
            "RoyalUCSFSideProfile.png",
            "RoyalUCSFRear34.png",
            "RoyalUCSFRear34DoorsOpen.png",
            "RoyalUCSFTopDown.png",
            "RoyalUCSFCabinTopDown.png",
        ],
        "pins": [
            "RoyalUCSFTopDown_pin.png",
            "RoyalUCSFFront34_thumb.png",
        ],
    },
    "06-Event-Medical-and-Playa": {
        "hero": [
            "RoyalBRCFront34.png",
            "RoyalBRCSideProfile.png",
            "RoyalBRCRear34.png",
            "RoyalBRCRear34DoorsOpen.png",
            "RoyalBRCTopDown.png",
            "RoyalBRCCabinTopDown.png",
            "RoyalEventUTVFront34.png",
            "RoyalEventUTVSideProfile.png",
            "RoyalEventUTVTopDown.png",
            "RoyalEventMedTentFront34.png",
        ],
        "pins": [
            "RoyalBRCTopDown_pin.png",
            "RoyalBRCFront34_thumb.png",
            "RoyalEventUTVTopDown_pin.png",
            "RoyalEventUTVFront34_thumb.png",
            "RoyalEventMedTentFront34_thumb.png",
        ],
    },
}


def copy_if_exists(src: Path, dst: Path) -> bool:
    if not src.exists():
        return False
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
    return True


def build_kit(dest: Path) -> dict:
    if dest.exists():
        shutil.rmtree(dest)
    dest.mkdir(parents=True, exist_ok=True)

    summary = {"folders": {}, "missing": [], "total_files": 0}

    # 1. Designer-friendly fleet family folders (01 through 06)
    for folder_name, spec in FLEET_BUCKETS.items():
        fdir = dest / folder_name
        fdir.mkdir(parents=True, exist_ok=True)
        copied = []
        for fname in spec["hero"]:
            src = ROOT / "cutouts" / "hero" / fname
            if copy_if_exists(src, fdir / fname):
                copied.append(fname)
            else:
                summary["missing"].append(f"cutouts/hero/{fname}")
        for fname in spec["pins"]:
            src = ROOT / "cutouts" / "map-pins" / fname
            if copy_if_exists(src, fdir / fname):
                copied.append(fname)
            else:
                summary["missing"].append(f"cutouts/map-pins/{fname}")
        summary["folders"][folder_name] = len(copied)

    # 2. 07-Equipment-Badges/
    badges_dir = dest / "07-Equipment-Badges"
    badges_dir.mkdir(parents=True, exist_ok=True)
    badge_files = sorted((ROOT / "cutouts" / "badges").glob("*.png"))
    for src in badge_files:
        copy_if_exists(src, badges_dir / src.name)
    summary["folders"]["07-Equipment-Badges"] = len(badge_files)

    # 3. 08-Map-Pins-and-Thumbs/
    pins_dir = dest / "08-Map-Pins-and-Thumbs"
    pins_dir.mkdir(parents=True, exist_ok=True)
    pin_files = sorted((ROOT / "cutouts" / "map-pins").glob("*.png"))
    for src in pin_files:
        copy_if_exists(src, pins_dir / src.name)
    summary["folders"]["08-Map-Pins-and-Thumbs"] = len(pin_files)

    # 4. 09-QA-Contact-Sheets/
    qa_dir = dest / "09-QA-Contact-Sheets"
    qa_dir.mkdir(parents=True, exist_ok=True)
    qa_files = sorted((ROOT / "previews").glob("*.png"))
    for src in qa_files:
        copy_if_exists(src, qa_dir / src.name)
    summary["folders"]["09-QA-Contact-Sheets"] = len(qa_files)

    # 5. Engineering & interactive runtime mirrors so showcase.html & prototypes/ work standalone!
    for rel_dir in ["cutouts", "previews", "spec", "prototypes", "docs"]:
        src_dir = ROOT / rel_dir
        if src_dir.exists():
            shutil.copytree(src_dir, dest / rel_dir, dirs_exist_ok=True)

    for rel_file in ["index.html", "showcase.html", "HANDOFF.md", "README.md"]:
        copy_if_exists(ROOT / rel_file, dest / rel_file)

    # Count total files
    summary["total_files"] = sum(1 for p in dest.rglob("*") if p.is_file())
    return summary


def main() -> int:
    parser = argparse.ArgumentParser(description="Package Royal-Fleet-Design-Kit")
    parser.add_argument("--dest", type=Path, default=DEFAULT_DIST, help="Output kit directory")
    parser.add_argument("--desktop", action="store_true", help="Also mirror to ~/Desktop/Royal-Fleet-Design-Kit")
    args = parser.parse_args()

    summary = build_kit(args.dest)
    print(f"Built kit at: {args.dest} ({summary['total_files']} files)")
    for k, v in summary["folders"].items():
        print(f"  {k}: {v} PNGs")
    if summary["missing"]:
        print(f"  Pending/missing optional assets ({len(summary['missing'])}): {', '.join(summary['missing'][:8])}{'...' if len(summary['missing']) > 8 else ''}")

    if args.desktop:
        try:
            if DEFAULT_DESKTOP.exists():
                shutil.rmtree(DEFAULT_DESKTOP)
            shutil.copytree(args.dest, DEFAULT_DESKTOP)
            print(f"Mirrored kit to Desktop: {DEFAULT_DESKTOP}")
        except PermissionError as exc:
            print(f"NOTE: Could not mirror to Desktop (permission/sandbox): {exc}", file=sys.stderr)
            return 2

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
