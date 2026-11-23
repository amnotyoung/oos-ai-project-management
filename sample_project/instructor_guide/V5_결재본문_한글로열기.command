#!/bin/zsh
PROJ="$(cd "$(dirname "$0")/.." && pwd)"
open -a "Hancom Office HWP" \
  "$PROJ/outputs/결재본문.hwpx" \
  "$PROJ/outputs/붙임_상세보고서.hwpx"
