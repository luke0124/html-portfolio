#!/usr/bin/env python3
"""Speed tweaks applied to every page after it is generated.

1. Font: the site serves its own copy of Inter Tight (fonts/inter-tight-latin.woff2,
   declared in css/styles.css) instead of waiting on Google Fonts, and asks the
   browser to fetch it straight away.
2. Photos: every JPEG shown on a page gets a smaller WebP twin next to it, and the
   <img> is wrapped in <picture> so browsers that support WebP (all current ones)
   download that instead. The JPEG stays as the fallback and for the photo viewer.

Run automatically by the page generators (via chrome.py); safe to run repeatedly.
"""
import os
import re

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
SITE = os.path.dirname(HERE)
FONT = "fonts/inter-tight-latin.woff2"
WEBP_QUALITY = 80

GOOGLE = re.compile(r'[ \t]*<link rel="preconnect" href="https://fonts\.g[^"]*"[^>]*>\n'
                    r'|[ \t]*<link href="https://fonts\.googleapis\.com/[^"]*" rel="stylesheet">\n')
PRELOAD = re.compile(r'[ \t]*<link rel="preload" href="[^"]*inter-tight[^"]*"[^>]*>\n')
IMG = re.compile(r'<img\b[^>]*>')
PICTURE = re.compile(r'<picture><source type="image/webp"[^>]*>(<img\b[^>]*>)</picture>')


def webp_for(page_dir, url):
    """Make (or refresh) the WebP twin of a local .jpg; return its URL, or None."""
    if not url.lower().endswith((".jpg", ".jpeg")) or "://" in url:
        return None
    src = os.path.normpath(os.path.join(page_dir, url))
    if not os.path.isfile(src):
        return None
    dst = os.path.splitext(src)[0] + ".webp"
    if not os.path.exists(dst) or os.path.getmtime(dst) < os.path.getmtime(src):
        with Image.open(src) as im:
            im.convert("RGB").save(dst, "WEBP", quality=WEBP_QUALITY, method=6)
    return os.path.splitext(url)[0] + ".webp"


def wrap(page_dir, tag):
    src = re.search(r'\ssrc="([^"]+)"', tag)
    if not src:
        return tag
    first = webp_for(page_dir, src.group(1))
    if not first:
        return tag
    srcset = re.search(r'\ssrcset="([^"]+)"', tag)
    if srcset:
        parts = []
        for item in srcset.group(1).split(","):
            bits = item.strip().split()
            w = webp_for(page_dir, bits[0])
            if not w:
                return tag
            parts.append(" ".join([w] + bits[1:]))
        ws = ", ".join(parts)
    else:
        ws = first
    sizes = re.search(r'\ssizes="([^"]+)"', tag)
    extra = f' sizes="{sizes.group(1)}"' if sizes else ""
    return f'<picture><source type="image/webp" srcset="{ws}"{extra}>{tag}</picture>'


def apply_page(path, root):
    s = open(path, encoding="utf-8").read()
    s = GOOGLE.sub("", s)
    s = PRELOAD.sub("", s)
    s = s.replace('  <link rel="stylesheet" href="', f'  <link rel="preload" href="{root}{FONT}" as="font" type="font/woff2" crossorigin>\n  <link rel="stylesheet" href="', 1)
    s = PICTURE.sub(lambda m: m.group(1), s)          # unwrap, then wrap afresh
    page_dir = os.path.dirname(path)
    s = IMG.sub(lambda m: wrap(page_dir, m.group(0)), s)
    with open(path, "w", encoding="utf-8") as f:
        f.write(s)


def apply(pages):
    for rel in pages:
        path = os.path.join(SITE, rel)
        s = open(path, encoding="utf-8").read()
        body = re.search(r"<body[^>]*>", s)
        root = (re.search(r'data-root="([^"]*)"', body.group(0)) or [None, ""])[1] if body else ""
        apply_page(path, root)
    print(f"optimize: own font + WebP photos on {len(pages)} pages")
