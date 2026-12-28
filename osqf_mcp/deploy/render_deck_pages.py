"""Draw decks straight to the web JPEGs of the chat's page viewer.

    python render_deck_pages.py <out_dir> <deck.pdf> [<deck.pdf> ...]

For decks that come in after the 300 dpi corpus was made. A page is drawn at 300 dpi in
memory and reduced as downsample_pages.py does it (1200 px wide, JPEG quality 70), so the
pages look the same. The file name without ".pdf" is the talk's slug. A deck named here is
drawn afresh, whatever <out_dir>/<slug>/ held; manifest.json gets its page count and keeps
the other talks' counts. Needs PyMuPDF and Pillow.
"""
import json
import shutil
import sys
from pathlib import Path

import fitz
from PIL import Image

W, Q, DPI = 1200, 70, 300


def draw(pdf: Path, out: Path) -> int:
    new = out / f".{pdf.stem}.new"
    shutil.rmtree(new, ignore_errors=True)
    new.mkdir(parents=True)
    with fitz.open(pdf) as doc:
        n = doc.page_count
        for i in range(n):
            px = doc[i].get_pixmap(dpi=DPI, alpha=False)
            im = Image.frombytes("RGB", (px.width, px.height), px.samples)
            if im.width > W:
                im = im.resize((W, int(im.height * W / im.width)), Image.LANCZOS)
            im.save(new / f"{i + 1}.jpg", "JPEG", quality=Q, optimize=True)
    if n == 0:
        raise ValueError("no pages")
    shutil.rmtree(out / pdf.stem, ignore_errors=True)
    new.rename(out / pdf.stem)
    return n


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    out = Path(sys.argv[1])
    out.mkdir(parents=True, exist_ok=True)
    mf = out / "manifest.json"
    counts = json.loads(mf.read_text()) if mf.exists() else {}
    failed = 0
    for pdf in map(Path, sys.argv[2:]):
        try:
            counts[pdf.stem] = draw(pdf, out)
            print(f"{pdf.stem}: {counts[pdf.stem]} pages", flush=True)
        except Exception as e:
            failed += 1
            print(f"FAIL {pdf.name}: {e}", flush=True)
    mf.write_text(json.dumps(dict(sorted(counts.items()))))
    print(f"manifest: {len(counts)} talks, {sum(counts.values())} pages; {failed} failed")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
