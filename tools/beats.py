#!/usr/bin/env python3
"""Musiqadan zarb (beat) vaqtlarini topadi: videoda kesim va effektlarni zarbga moslash uchun (librosa).

Ishlatish: python3 tools/beats.py musiqa.mp3 [chiqish.json]
Natija: {"tempo": 120.0, "beats": [0.52, 1.02, ...], "onsets": [...]} — soniyalarda.
"""
import json
import sys

import librosa


def main() -> None:
    if len(sys.argv) < 2:
        sys.exit("Foydalanish: python3 tools/beats.py musiqa.mp3 [chiqish.json]")
    y, sr = librosa.load(sys.argv[1])
    tempo, frames = librosa.beat.beat_track(y=y, sr=sr)
    onsets = librosa.onset.onset_detect(y=y, sr=sr, units="time")
    out = {
        "tempo": round(float(tempo[0] if hasattr(tempo, "__len__") else tempo), 1),
        "beats": [round(float(t), 3) for t in librosa.frames_to_time(frames, sr=sr)],
        "onsets": [round(float(t), 3) for t in onsets],
    }
    text = json.dumps(out, ensure_ascii=False)
    if len(sys.argv) > 2:
        open(sys.argv[2], "w").write(text)
    print(text if len(sys.argv) <= 2 else f"tempo {out['tempo']}, {len(out['beats'])} zarb -> {sys.argv[2]}")


if __name__ == "__main__":
    main()
