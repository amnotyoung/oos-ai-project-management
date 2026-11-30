#!/usr/bin/env python3
"""Generate wiki/manifest.json and wiki/sample-bundle.js from sample_project/wiki/."""
import json
import os
import unicodedata

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIKI_SRC = os.path.join(ROOT, "sample_project", "wiki")
OUT_DIR = os.path.join(ROOT, "wiki")

IMAGE_EXTS = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".svg"}

files_meta = []
bundle_docs = {}
bundle_images = []

for dirpath, dirnames, filenames in os.walk(WIKI_SRC):
    dirnames[:] = sorted(d for d in dirnames if d not in (".obsidian", ".git", "__pycache__"))
    for fn in sorted(filenames):
        if fn in (".DS_Store",):
            continue
        full = os.path.join(dirpath, fn)
        rel = unicodedata.normalize("NFC", os.path.relpath(full, WIKI_SRC).replace(os.sep, "/"))
        ext = os.path.splitext(fn)[1].lower()
        if ext == ".md":
            content = open(full, encoding="utf-8").read()
            files_meta.append({"path": rel, "type": "md", "size": len(content.encode("utf-8"))})
            bundle_docs[rel] = content
        elif ext in IMAGE_EXTS:
            files_meta.append({"path": rel, "type": "image", "size": os.path.getsize(full)})
            bundle_images.append(rel)

manifest = {
    "name": "sample_project/wiki",
    "baseUrl": "../sample_project/wiki",
    "files": files_meta,
}

with open(os.path.join(OUT_DIR, "manifest.json"), "w", encoding="utf-8") as f:
    json.dump(manifest, f, ensure_ascii=False, indent=2)

bundle = {
    "name": "sample_project/wiki",
    "baseUrl": "../sample_project/wiki",
    "docs": bundle_docs,
    "images": bundle_images,
}

with open(os.path.join(OUT_DIR, "sample-bundle.js"), "w", encoding="utf-8") as f:
    f.write("window.__SAMPLE_WIKI_BUNDLE__ = ")
    json.dump(bundle, f, ensure_ascii=False)
    f.write(";\n")

print(f"Generated wiki/manifest.json and wiki/sample-bundle.js ({len(bundle_docs)} md, {len(bundle_images)} images)")
