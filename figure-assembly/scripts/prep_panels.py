#!/usr/bin/env python3
"""prep_panels.py - panel preparation for multi-panel docking figures (figure-assembly staging).

Subcommands (each prints what it did and the checks it ran):
  content-crop  IN OUT [--pad 12]                       crop a render to its non-white content
  pad-aspect    IN OUT --hw RATIO                       pad white top/bottom (or sides) to a target h/w
  pdbsum-diagram IN OUT                                 keep only the Chain A / Chain B residue diagram
  rama-clean    PDF OUT [--dpi 600] [--keep-labels]     PROCHECK page -> plot crop, residue labels removed
  bokeh-crop    IN OUT [--keep-legend] [--keep-title]   cut toolbar (+ underline bars), legend, title
  edge-check    IN [IN ...]                              MOLECULE RENDERS ONLY: ink on an edge = CLIPPED (exit 1)
                                                        (plot panels have frames on their edges by design)
  sharpen       IN OUT --mm W [--dpi 600] [--radius 3 --percent 120 --threshold 3]
                                                        upscale a low-resolution raster to its placed width
                                                        (Lanczos) + unsharp mask; CONTENT-CHANGING: author
                                                        permission per panel; prints the SOURCE dpi
  rotate        IN OUT --deg D [--pad 12]                in-plane turn (CCW +), white fill, then content crop
  axis          IN [--chain pink|blue|all]               long-axis angle (deg) of a chain's pixels, for matching views
Requires: Pillow, numpy; rama-clean also needs PyMuPDF (pip install pymupdf).
"""
import sys, re, argparse
import numpy as np
from PIL import Image
Image.MAX_IMAGE_PIXELS = None

def load_rgb(path):
    """Open any PNG/JPEG/TIFF as RGB with transparency flattened onto WHITE.
    (Bokeh save-icon exports are RGBA; a plain .convert('RGB') turns transparent pixels black.)"""
    im = Image.open(path)
    if im.mode in ("RGBA", "LA") or (im.mode == "P" and "transparency" in im.info):
        im = im.convert("RGBA"); bg = Image.new("RGBA", im.size, (255, 255, 255, 255))
        return Image.alpha_composite(bg, im).convert("RGB")
    return im.convert("RGB")

def ink(a, thr=245):
    return (a[:, :, :3].min(2) < thr)

def content_crop(a_in, a_out, pad=12, thr=250):
    im = load_rgb(a_in); a = np.array(im)
    ys, xs = np.where((a < thr).any(2))
    box = (max(0, xs.min() - pad), max(0, ys.min() - pad), min(im.width, xs.max() + pad + 1), min(im.height, ys.max() + pad + 1))
    out = im.crop(box); out.save(a_out)
    print(f"content-crop {a_in}: content x{xs.min()}-{xs.max()} y{ys.min()}-{ys.max()} -> {out.size} h/w {out.height/out.width:.3f}")

def pad_aspect(a_in, a_out, hw):
    im = load_rgb(a_in); w, h = im.size
    if h / w < hw:
        nh = round(w * hw); out = Image.new("RGB", (w, nh), "white"); out.paste(im, (0, (nh - h) // 2))
    else:
        nw = round(h / hw); out = Image.new("RGB", (nw, h), "white"); out.paste(im, ((nw - w) // 2, 0))
    out.save(a_out); print(f"pad-aspect {a_in}: {im.size} -> {out.size} h/w {out.height/out.width:.3f}")

def pdbsum_diagram(a_in, a_out):
    """PDBsum 'Residue interactions across interface' screenshot -> Chain A/B diagram only.
    Finds the title block ('Residue interactions...' + 'Coloured by residue type'), then the
    'Chain A / Chain B' header that follows it, and the last residue row above the Key row."""
    im = load_rgb(a_in); a = np.array(im).astype(int); H, W = a.shape[:2]
    rows = ink(a, 235).any(1)
    # blocks of ink rows
    blocks = []; s = None
    for y in range(H):
        if rows[y] and s is None: s = y
        if not rows[y] and s is not None: blocks.append((s, y - 1)); s = None
    if s is not None: blocks.append((s, H - 1))
    # anchor = the 'Chain A  Chain B' header: the first rows holding both PDBsum's Chain A violet
    # (204,102,255) and Chain B red (255,0,0) text, violet to the left of red
    vio = (np.abs(a[:, :, 0] - 204) < 12) & (np.abs(a[:, :, 1] - 102) < 12) & (a[:, :, 2] > 240)
    red = (a[:, :, 0] > 240) & (a[:, :, 1] < 15) & (a[:, :, 2] < 15)
    hdr = [y for y in range(H) if vio[y].sum() >= 4 and red[y].sum() >= 4
           and np.where(vio[y])[0].mean() < np.where(red[y])[0].mean()]
    if not hdr: sys.exit("pdbsum-diagram: 'Chain A / Chain B' header not found; crop by hand")
    top = next(b0 for b0, b1 in blocks if b0 <= hdr[0] <= b1)
    # the 'Key:' row: first block containing bold black text at the far left after the diagram
    key_rows = [b0 for b0, b1 in blocks if b0 > top + 50 and ink(a[b0:b1 + 1, :60], 120).any()]
    bottom_limit = key_rows[0] - 1 if key_rows else H - 1
    diag_rows = [b for b in blocks if b[0] >= top and b[1] < bottom_limit]
    bot = diag_rows[-1][1]
    cols = np.where(ink(a[top:bot + 1], 235).any(0))[0]
    # the diagram is the left block of columns; stop at the first wide blank gap
    gaps = np.where(np.diff(cols) > 40)[0]; right = cols[gaps[0]] if len(gaps) else cols.max()
    box = (max(0, cols.min() - 4), max(0, top - 4), min(W, right + 5), min(H, bot + 5))
    out = im.crop(box); out.save(a_out)
    print(f"pdbsum-diagram {a_in}: rows {top}-{bot}, cols {cols.min()}-{right} -> {out.size} h/w {out.height/out.width:.3f}")

LAB = re.compile(r"[A-Z]{3} +\d+ +\([A-Z]\)")
LABSTR = re.compile(rb"\(([A-Z]{3} \d+ \\\([A-Z]\\\))\)Tj")
def rama_clean(pdf, a_out, dpi=600, keep_labels=False, crop_letter=(85, 162, 1109, 1086)):
    """PROCHECK Ramachandran page (US Letter, Ghostscript PDF). Crop box is in 150-dpi page pixels
    (measured once; PROCHECK's layout is fixed) and scaled to the chosen dpi.
    Label removal blanks each '(RES nnn \\(A\\))Tj' text operator in the content stream; redaction
    boxes are NOT used because they also erase overlapping axis text (e.g. the Psi '0' tick)."""
    import pymupdf
    def spans(pg):
        return [(s["text"].strip(), tuple(round(v, 1) for v in s["bbox"])) for b in pg.get_text("dict")["blocks"]
                for l in b.get("lines", []) for s in l["spans"] if s["text"].strip()]
    def raster(doc):
        pix = doc[0].get_pixmap(dpi=dpi); return np.frombuffer(pix.samples, dtype=np.uint8).reshape(pix.h, pix.w, pix.n)[:, :, :3].astype(int)
    base = pymupdf.open(pdf); before = spans(base[0]); A = raster(base)
    doc = pymupdf.open(pdf)
    labels = [s for s in before if LAB.fullmatch(s[0])]
    stats = [s[0] for s in before if "%" in s[0]]
    if not keep_labels:
        x = doc[0].get_contents()[0]; raw = doc.xref_stream(x)
        found = [m.group(1).decode() for m in LABSTR.finditer(raw)]
        doc.update_stream(x, LABSTR.sub(b"()Tj", raw))
        after = spans(doc[0]); B = raster(doc)
        keep = [s for s in before if not LAB.fullmatch(s[0])]
        lost = [s for s in keep if s not in after]; left = [s for s in after if LAB.fullmatch(s[0])]
        diff = np.abs(A - B).sum(2) > 0; k = dpi / 72; inside = np.zeros_like(diff)
        for t, bb in labels: inside[int(bb[1] * k) - 3:int(bb[3] * k) + 4, int(bb[0] * k) - 3:int(bb[2] * k) + 4] = True
        outside = int((diff & ~inside).sum())
        ok = len(found) == len(labels) and not left and not lost and outside == 0
        print(f"rama-clean {pdf}: labels in text layer {len(labels)} {[t for t,_ in labels]} | blanked {len(found)} | "
              f"other text lost {len(lost)} | changed px outside label boxes {outside} -> {'CLEAN' if ok else 'NOT CLEAN - STOP'}")
        if not ok: sys.exit(1)
    else:
        B = A
    s = dpi / 150; L, T, R, Bm = [round(v * s) for v in crop_letter]
    Image.fromarray(B[T:Bm, L:R].astype(np.uint8)).save(a_out)
    print(f"   page statistics lines (identity check): {stats[:4]}")
    print(f"   crop -> {R-L} x {Bm-T} px at {dpi} dpi, h/w {(Bm-T)/(R-L):.3f}")

def bokeh_has_legend(html):
    """True if the Bokeh HTML export contains a Legend model (scatters do; HADDOCK box plots do not)."""
    return '"type":"Legend"' in open(html, encoding="utf8", errors="replace").read()

def bokeh_crop(a_in, a_out, keep_legend=False, keep_title=False, no_legend=False):
    """HADDOCK Bokeh screenshot (toolbar on top, legend at right). Cut lines are FOUND, not fixed:
    toolbar = everything down to the last toolbar-blue underline row; legend = right-most ink block;
    title = bold text above the plot frame. A box plot has no legend and no title."""
    im = load_rgb(a_in); a = np.array(im).astype(int); H, W = a.shape[:2]; k = ink(a)
    blue = (np.abs(a[:, :, 0] - 38) < 40) & (np.abs(a[:, :, 1] - 170) < 40) & (a[:, :, 2] > 190)
    brow = np.where(blue[:min(H, 400)].any(1))[0]
    top = brow.max() + 1 if len(brow) else 0
    if len(brow):
        while top < H and k[top].sum() > 0 and k[top].sum() < 0.5 * W: top += 1   # finish the underline block
    frame = next(r for r in range(top, H) if k[r].sum() > 0.6 * W)              # plot frame top line
    if not keep_title:
        above = np.where(k[top:frame - 2].any(1))[0]
        top = (top + above.max() + frame) // 2 if len(above) else max(top, frame - 4)
    right = W
    if no_legend:                                         # e.g. box plot: trim white margin only
        cols = np.where(k[top:].any(0))[0]; right = min(W, cols.max() + 12)
    elif not keep_legend:
        cols = k[top:].any(0); c = W - 1
        while c > 0 and not cols[c]: c -= 1
        while c > 0 and cols[c]: c -= 1
        g1 = c
        while c > 0 and not cols[c]: c -= 1
        right = (g1 + c) // 2 if c > 0.5 * W else W        # no legend block found -> keep width
    out = im.crop((0, top, right, H)); out.save(a_out)
    left_blue = int(((np.abs(np.array(out)[:, :, 0].astype(int) - 38) < 40) & (np.array(out)[:, :, 2] > 190) &
                     (np.abs(np.array(out)[:, :, 1].astype(int) - 170) < 40))[:40].sum())
    print(f"bokeh-crop {a_in}: top cut {top}, right cut {right} -> {out.size} h/w {out.height/out.width:.3f}; "
          f"toolbar-blue px left at top: {left_blue}")

def edge_check(paths, thr=250):
    bad = 0
    for pth in paths:
        a = np.array(load_rgb(pth)); m = (a < thr).any(2)
        e = dict(top=int(m[0].sum()), bottom=int(m[-1].sum()), left=int(m[:, 0].sum()), right=int(m[:, -1].sum()))
        clipped = any(e.values()); bad |= clipped
        print(f"edge-check {pth}: {a.shape[1]}x{a.shape[0]} ink px on edges {e} -> {'CLIPPED' if clipped else 'clear'}")
    return 1 if bad else 0

def sharpen(a_in, a_out, mm, dpi=600, radius=3, percent=120, threshold=3):
    """Resize to the placed width at `dpi` with Lanczos, then unsharp mask (tested on a PDBsum panel, 2026-11-23:
    chosen over bilinear and plain Lanczos; a per-colour vector trace was rejected - it distorted text).
    The output's nominal dpi is arithmetic, not detail: report the source dpi in methods and checks."""
    from PIL import ImageFilter
    im = load_rgb(a_in); w0, h0 = im.size
    w = round(mm / 25.4 * dpi); h = round(h0 * w / w0)
    out = im.resize((w, h), Image.LANCZOS).filter(
        ImageFilter.UnsharpMask(radius=radius, percent=percent, threshold=threshold))
    out.save(a_out)
    print(f"sharpen {a_in}: {w0}x{h0} -> {w}x{h} at {mm} mm; SOURCE dpi {w0 / (mm / 25.4):.0f} "
          f"(nominal {dpi}); Lanczos + unsharp r{radius} {percent}% t{threshold}")

def rotate(a_in, a_out, deg, pad=12, thr=250):
    """In-plane rotation (= PyMOL 'turn z'): labels tilt and lighting turns with the image."""
    im = load_rgb(a_in).rotate(deg, resample=Image.BICUBIC, expand=True, fillcolor=(255, 255, 255))
    a = np.array(im); ys, xs = np.where((a < thr).any(2))
    im = im.crop((max(0, xs.min() - pad), max(0, ys.min() - pad), min(im.width, xs.max() + pad + 1), min(im.height, ys.max() + pad + 1)))
    im.save(a_out)
    print(f"rotate {a_in}: {deg:+.1f} deg CCW -> {im.size} h/w {im.height/im.width:.3f} (labels in the render tilt by the same angle)")

def axis(a_in, chain="all"):
    """Long-axis angle of a chain's pixels (PCA; deg, image x to the right, y up). Surface bulk biases it:
    compare views by eye as well."""
    a = np.array(load_rgb(a_in)).astype(int); m = (a < 245).any(2)
    if chain == "pink": m &= a[:, :, 0] > a[:, :, 2] + 20
    if chain == "blue": m &= a[:, :, 2] > a[:, :, 0] + 40
    ys, xs = np.where(m); w, v = np.linalg.eigh(np.cov(np.vstack([xs, -ys])))
    ang = np.degrees(np.arctan2(v[1, 1], v[0, 1])); ang = ang - 180 if ang > 90 else ang + 180 if ang < -90 else ang
    print(f"axis {a_in} [{chain}]: {ang:.1f} deg; centroid x {xs.mean():.0f} y {ys.mean():.0f}")
    return ang

if __name__ == "__main__":
    p = argparse.ArgumentParser(); sp = p.add_subparsers(dest="cmd", required=True)
    c = sp.add_parser("content-crop"); c.add_argument("inp"); c.add_argument("out"); c.add_argument("--pad", type=int, default=12)
    c = sp.add_parser("pad-aspect"); c.add_argument("inp"); c.add_argument("out"); c.add_argument("--hw", type=float, required=True)
    c = sp.add_parser("pdbsum-diagram"); c.add_argument("inp"); c.add_argument("out")
    c = sp.add_parser("rama-clean"); c.add_argument("pdf"); c.add_argument("out"); c.add_argument("--dpi", type=int, default=600); c.add_argument("--keep-labels", action="store_true")
    c = sp.add_parser("bokeh-crop"); c.add_argument("inp"); c.add_argument("out"); c.add_argument("--keep-legend", action="store_true"); c.add_argument("--keep-title", action="store_true")
    c.add_argument("--html", help="the source HTML; used to decide whether the plot has a legend"); c.add_argument("--no-legend", action="store_true")
    c = sp.add_parser("edge-check"); c.add_argument("inp", nargs="+")
    c = sp.add_parser("sharpen"); c.add_argument("inp"); c.add_argument("out"); c.add_argument("--mm", type=float, required=True)
    c.add_argument("--dpi", type=int, default=600); c.add_argument("--radius", type=float, default=3)
    c.add_argument("--percent", type=int, default=120); c.add_argument("--threshold", type=int, default=3)
    c = sp.add_parser("rotate"); c.add_argument("inp"); c.add_argument("out"); c.add_argument("--deg", type=float, required=True); c.add_argument("--pad", type=int, default=12)
    c = sp.add_parser("axis"); c.add_argument("inp"); c.add_argument("--chain", default="all", choices=["all", "pink", "blue"])
    a = p.parse_args()
    if a.cmd == "content-crop": content_crop(a.inp, a.out, a.pad)
    elif a.cmd == "pad-aspect": pad_aspect(a.inp, a.out, a.hw)
    elif a.cmd == "pdbsum-diagram": pdbsum_diagram(a.inp, a.out)
    elif a.cmd == "rama-clean": rama_clean(a.pdf, a.out, a.dpi, a.keep_labels)
    elif a.cmd == "edge-check": sys.exit(edge_check(a.inp))
    elif a.cmd == "sharpen": sharpen(a.inp, a.out, a.mm, a.dpi, a.radius, a.percent, a.threshold)
    elif a.cmd == "rotate": rotate(a.inp, a.out, a.deg, a.pad)
    elif a.cmd == "axis": axis(a.inp, a.chain)
    elif a.cmd == "bokeh-crop":
        nl = a.no_legend or (a.html is not None and not bokeh_has_legend(a.html))
        if a.html: print(f"   legend in HTML: {not nl}")
        bokeh_crop(a.inp, a.out, a.keep_legend, a.keep_title, nl)
