#!/usr/bin/env bash
# One-time setup: checks ffmpeg and Node, installs a local speech-to-text engine, creates the folders.
set -e
cd "$(dirname "$0")/.."
command -v ffmpeg >/dev/null || { echo "Install ffmpeg first (macOS: brew install ffmpeg)"; exit 1; }
command -v npx >/dev/null || { echo "Install Node.js 18+ first (it runs the shared-brain memory server)"; exit 1; }
python3 -m pip install --quiet numpy pillow
python3 -m pip install --quiet librosa   # musiqa zarbini (beat) topish
# Manim (matematik animatsiya): o'z muhitida, tizim setuptools'i srt paketini buzmasin
command -v pkg-config >/dev/null || echo "Manim uchun: sudo apt-get install -y libpango1.0-dev libcairo2-dev pkg-config"
python3 -m venv tools/.manim && tools/.manim/bin/pip install --quiet -U pip setuptools wheel && tools/.manim/bin/pip install --quiet manim \
  && echo "manim: tools/.manim/bin/manim -ql scene.py Scene" || echo "manim o'rnatilmadi (yuqoridagi tizim kutubxonalari kerak)"
(cd tools/remotion-cartoon && npm install --silent)   # three.js + React Three Rapier (fizika)
if python3 -m pip install --quiet faster-whisper; then
  echo "speech-to-text: faster-whisper (downloads its model on first use)"
else
  echo "faster-whisper did not install, using sherpa-onnx Whisper instead"
  python3 -m pip install --quiet sherpa-onnx
  mkdir -p tools/models
  curl -L -o /tmp/whisper-tiny.en.tar.bz2 https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-whisper-tiny.en.tar.bz2
  tar xjf /tmp/whisper-tiny.en.tar.bz2 -C tools/models
fi
mkdir -p inbox out done brain
echo
echo "Ready. Put raw clips in inbox/, start Claude Code here with: claude"
echo "then type: /edit-clips"
