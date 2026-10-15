#!/usr/bin/env python3
"""Extract embedded assets from the clickable prototype into app/assets/.

Reads prototype/ms27-app-prototype.html only (never writes to it) and emits:
  app/assets/brand/      vec.webp, ms27-logo.png
  app/assets/partners/   <key>-white.<ext>, <key>-dark.<ext>
  app/assets/icons/      i-<name>.svg  (inline <symbol>s wrapped as standalone SVGs)

Run from the repo root: python3 tools/extract_prototype_assets.py
"""
from __future__ import annotations

import base64
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROTOTYPE = ROOT / "prototype" / "ms27-app-prototype.html"
ASSETS = ROOT / "app" / "assets"

# CSS selector -> (subfolder, file stem). Unknown selectors fall back to partners/<selector>.
NAMED = {
    ".vec": ("brand", "vec"),
    ".logo": ("brand", "ms27-logo"),
}
EXT = {"png": "png", "webp": "webp", "jpeg": "jpg", "jpg": "jpg", "svg+xml": "svg", "gif": "gif"}

DATA_URI = re.compile(
    r"(?P<sel>\.[\w-]+)\s*\{[^}]*?url\(\s*['\"]?data:image/(?P<mime>[\w+]+);base64,(?P<b64>[A-Za-z0-9+/=]+)"
)
SYMBOL = re.compile(r"<symbol\s+id=\"(?P<id>i-[\w-]+)\"(?P<attrs>[^>]*)>(?P<body>.*?)</symbol>", re.S)
VIEWBOX = re.compile(r'viewBox="([^"]+)"')


def partner_name(selector: str) -> tuple[str, str]:
    # .lg-step-w -> partners/step-white, .lg-step-d -> partners/step-dark
    m = re.fullmatch(r"\.lg-(?P<key>[\w]+)-(?P<v>[wd])", selector)
    if m:
        return "partners", f"{m.group('key')}-{'white' if m.group('v') == 'w' else 'dark'}"
    return "partners", selector.lstrip(".")


def write(path: Path, data: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    print(f"  {path.relative_to(ROOT)}  {len(data):,} B")


def main() -> int:
    if not PROTOTYPE.exists():
        print(f"prototype not found: {PROTOTYPE}", file=sys.stderr)
        return 1
    html = PROTOTYPE.read_text(encoding="utf-8")

    print("Raster/vector assets:")
    seen: set[str] = set()
    for m in DATA_URI.finditer(html):
        sel, mime, b64 = m.group("sel"), m.group("mime"), m.group("b64")
        if sel in seen:
            continue
        seen.add(sel)
        folder, stem = NAMED.get(sel) or partner_name(sel)
        ext = EXT.get(mime, mime)
        raw = base64.b64decode(b64, validate=True)
        # Sanity: magic bytes
        if ext == "png" and not raw.startswith(b"\x89PNG"):
            print(f"  warning: {sel} declared png but magic bytes differ", file=sys.stderr)
        if ext == "webp" and raw[:4] != b"RIFF":
            print(f"  warning: {sel} declared webp but magic bytes differ", file=sys.stderr)
        write(ASSETS / folder / f"{stem}.{ext}", raw)

    print("Icons:")
    count = 0
    for m in SYMBOL.finditer(html):
        vb = VIEWBOX.search(m.group("attrs"))
        viewbox = vb.group(1) if vb else "0 0 24 24"
        body = m.group("body").strip()
        svg = (
            f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{viewbox}" fill="none" '
            f'stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">'
            f"{body}</svg>\n"
        )
        write(ASSETS / "icons" / f"{m.group('id')}.svg", svg.encode("utf-8"))
        count += 1
    print(f"done: {len(seen)} images, {count} icons")
    return 0


if __name__ == "__main__":
    sys.exit(main())
