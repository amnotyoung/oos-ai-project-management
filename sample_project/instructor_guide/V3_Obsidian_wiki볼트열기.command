#!/bin/zsh
PROJ="$(cd "$(dirname "$0")/.." && pwd)"
VAULT="$PROJ/wiki"

/usr/bin/python3 - "$VAULT" << 'PY'
import json, os, subprocess, sys, unicodedata, urllib.parse
from pathlib import Path

vault = Path(sys.argv[1]).resolve()
vault_nfc = unicodedata.normalize("NFC", str(vault))
cfg_path = Path.home() / "Library/Application Support/obsidian/obsidian.json"

matched_path = None
if cfg_path.exists():
    try:
        cfg = json.loads(cfg_path.read_text(encoding="utf-8"))
        for info in cfg.get("vaults", {}).values():
            p = info.get("path", "")
            if unicodedata.normalize("NFC", p) == vault_nfc:
                matched_path = p
                break
    except Exception:
        pass

if matched_path:
    # Open index.md inside the exact registered path (avoids macOS NFD/NFC mismatch)
    target = os.path.join(matched_path, "index.md")
    uri = "obsidian://open?path=" + urllib.parse.quote(target)
    subprocess.run(["open", uri], check=False)
else:
    subprocess.run(["pbcopy"], input=str(vault).encode("utf-8"), check=False)
    print("\n[안내] Obsidian에 'sample_project/wiki' 볼트가 아직 1회 등록되지 않았습니다.")
    print("       경로가 클립보드에 복사되었습니다:")
    print(f"       {vault}\n")
    print("  1) 열리는 Obsidian 창에서 [폴더를 보관함으로 열기 (Open folder as vault)] 클릭")
    print("  2) 파일 선택창에서 Cmd + Shift + G → Cmd + V → Enter → 열기")
    print("  3) 1회 등록 후부터는 이 파일을 더블클릭하면 바로 열립니다.\n")
    subprocess.run(["open", "-R", str(vault)], check=False)
    subprocess.run(["open", "-a", "Obsidian"], check=False)
PY
