#!/usr/bin/env bash
# One-time setup: checks ffmpeg and Node, installs a local speech-to-text engine, creates the folders.
set -e
cd "$(dirname "$0")/.."
command -v ffmpeg >/dev/null || { echo "Install ffmpeg first (macOS: brew install ffmpeg)"; exit 1; }
command -v npx >/dev/null || { echo "Install Node.js 18+ first (it runs the shared-brain memory server)"; exit 1; }
python3 -m pip install --quiet numpy pillow
# GigaAM: main speech-to-text (Uzbek, Russian, English, Kazakh, Kyrgyz); its model downloads on first use
python3 -m pip install --quiet -U setuptools wheel || true
if python3 -m pip install --quiet "git+https://github.com/salute-developers/GigaAM.git@323ca6982c2238f9a7dd728e769dce09e1bcb908"; then
  echo "speech-to-text: GigaAM"
else
  echo "GigaAM did not install, falling back to Whisper"
fi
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
# Motion kutubxonalari (2026-12-11): GSAP, anime.js, Lottie, Motion Canvas, Excalidraw, Three.js
(cd tools/motion-libs && npm install --silent --no-audit --no-fund)
# REA — Reverse Engineer Anything (2026-12-11): CLI + skill (boshqa ilovadan kerakli qismni o'rganish uchun)
npm install -g --silent rea-agents@7.0.0 && mkdir -p ~/.claude/skills && cp -r "$(npm root -g)/rea-agents/skills/reverse-engineer-anything" ~/.claude/skills/

# Dizayn skill'lari (egasi 2026-12-11): Emil Kowalski, Anthropic frontend-design, App Store screenshots, gstack.
# Foydalanuvchi darajasida (~/.claude/skills) o'rnatiladi; gstack telemetriyasi o'chiq.
SK=$HOME/.claude/skills; mkdir -p "$SK"; T=$(mktemp -d)
git clone -q --depth 1 https://github.com/emilkowalski/skills "$T/emil" && for d in "$T"/emil/skills/*/; do [ -e "$SK/$(basename "$d")" ] || cp -r "$d" "$SK/"; done
git clone -q --depth 1 https://github.com/anthropics/skills "$T/anth" && [ -e "$SK/frontend-design" ] || cp -r "$T/anth/skills/frontend-design" "$SK/"
git clone -q --depth 1 https://github.com/ParthJadhav/app-store-screenshots "$T/aps" && [ -e "$SK/app-store-screenshots" ] || cp -r "$T/aps/skills/app-store-screenshots" "$SK/"
mkdir -p "$HOME/.gstack" && printf 'telemetry: off\n' > "$HOME/.gstack/config.yaml"
[ -d "$SK/gstack" ] || git clone -q --single-branch --depth 1 https://github.com/garrytan/gstack.git "$SK/gstack"
(cd "$SK/gstack" && GSTACK_TELEMETRY_OFF=1 ./setup --yes --no-plan-tune-hooks >/dev/null 2>&1) || echo "gstack setup: tekshiring"
# Egasi 2026-12-12: Unslop (UI'dagi «AI qilgan» belgilarni tozalaydi), Anthropic claude-code-setup
# (loyihaga mos hook/skill/MCP tavsiyalari), Agent Reach (YouTube, Reddit, X va boshqalarni o'qish, faqat o'qish).
git clone -q --depth 1 https://github.com/heydamir/unslop "$T/unslop" && { [ -e "$SK/unslop" ] || cp -r "$T/unslop/skills/unslop" "$SK/"; }
git clone -q --depth 1 https://github.com/anthropics/claude-plugins-official "$T/cpo" && { [ -e "$SK/claude-automation-recommender" ] || cp -r "$T/cpo/plugins/claude-code-setup/skills/claude-automation-recommender" "$SK/"; }
command -v agent-reach >/dev/null || { uv tool install https://github.com/Panniantong/Agent-Reach/releases/download/v1.6.1/agent-reach.zip >/dev/null 2>&1 && "$HOME/.local/bin/agent-reach" setup >/dev/null 2>&1; } || echo "agent-reach: tekshiring"
rm -rf "$T"
# Egasi 2026-12-12: video vositalari — Manim (grafik/formula animatsiyalari), librosa (tools/beats.py: musiqa zarbiga
# moslash), React Three Fiber + Rapier (tools/r3f-physics: 3D fizika sahnalari), Video ShotCraft (ilova promo-videolari,
# Apache-2.0) va pixelfx (piksel effektlar, MIT) skill'lari.
python3 -m pip install --quiet manim librosa || echo "manim/librosa: tekshiring (manim uchun libcairo/pango kerak)"
(cd tools/r3f-physics && npm install --silent --no-audit --no-fund) || echo "r3f-physics: tekshiring"
T=$(mktemp -d); SK=$HOME/.claude/skills; mkdir -p "$SK"
git clone -q --depth 1 https://github.com/Vincentwei1021/video-shotcraft "$T/vs" && { [ -e "$SK/video-shotcraft" ] || { mkdir -p "$SK/video-shotcraft" && (cd "$T/vs" && tar --exclude=./demos --exclude=./gallery --exclude=./videos --exclude=./.git -cf - .) | tar -xf - -C "$SK/video-shotcraft"; }; }
git clone -q --depth 1 https://github.com/patch-gg/pixelfx "$T/px" && { [ -e "$SK/pixelfx" ] || cp -r "$T/px/skills/pixelfx" "$SK/"; }
rm -rf "$T"
# Egasi 2027-01-01: MotionSites skill'lari (kino uslubidagi sayt, 3D sayt, walk-in). Namunalari © MotionSites: repoga ko'chirilmaydi, faqat shu yerdan o'rnatiladi.
T=$(mktemp -d); SK=$HOME/.claude/skills; mkdir -p "$SK"
if git clone -q https://github.com/Motionsites-AI/claude-skill "$T/ms" && git -C "$T/ms" checkout -q 325d8ba22464cd21de405968d17f7bf1e4ab22ac; then
  for d in "$T"/ms/plugins/motionsites-web-builder/skills/*/; do [ -e "$SK/$(basename "$d")" ] || cp -r "$d" "$SK/"; done
else echo "MotionSites: tekshiring"; fi
rm -rf "$T"
