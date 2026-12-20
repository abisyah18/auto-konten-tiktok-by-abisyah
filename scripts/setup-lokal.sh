#!/usr/bin/env bash
# Setup folder kerja lokal untuk skill produksi-video-tiktok.
set -eu
mkdir -p "$HOME/workspace/pembelajaran" \
         "$HOME/workspace/produksi" \
         "$HOME/workspace/editing" \
         "$HOME/workspace/upload" \
         "$HOME/workspace/tools"
echo "Folder kerja siap:"
echo "  ~/workspace/pembelajaran"
echo "  ~/workspace/produksi"
echo "  ~/workspace/editing"
echo "  ~/workspace/upload"
echo "  ~/workspace/tools"
command -v ffmpeg >/dev/null && echo "ffmpeg: ada" || echo "ffmpeg: BELUM ada, instal dulu"
command -v git >/dev/null && echo "git: ada" || echo "git: BELUM ada, instal dulu"
