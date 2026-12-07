"""GigaAM speech-to-text with word timestamps (Uzbek, Russian, English, Kazakh, Kyrgyz).

The office's first choice for captions since 2026-12-07: it hears Uzbek far better than Whisper.
Install: see tools/setup.sh. The model (~1.5 GB) downloads to ~/.cache/gigaam on first use.
"""
import os, subprocess, tempfile

_MODEL = None


def _model(lang=None):
    global _MODEL
    if _MODEL is None:
        import gigaam  # ImportError when not installed: callers fall back to Whisper
        _MODEL = gigaam.load_model(os.environ.get("GIGAAM_MODEL", "multilingual_v2_rnnt"), device="cpu",
                                   fp16_encoder=False, language=lang or os.environ.get("GIGAAM_LANG", "uz"))
    return _MODEL


def words(path, lang=None):
    """[(word, start, end)] in seconds. Uses the punctuated text when it kept every word, else the raw one."""
    fd, wav = tempfile.mkstemp(suffix=".wav"); os.close(fd)
    try:
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", path, "-ac", "1", "-ar", "16000", wav], check=True, capture_output=True)
        r = _model(lang).transcribe_longform(wav, word_timestamps=True)
    finally:
        os.unlink(wav)
    if not isinstance(r, dict):
        r = {"raw": r}
    pick = lambda res: [(w.text, float(w.start), float(w.end)) for s in res.segments for w in (s.words or [])]
    raw = pick(r["raw"])
    e2e = pick(r["e2e"]) if "e2e" in r and r["e2e"].has_word_timestamps else []
    return e2e if e2e and len(e2e) >= 0.95 * len(raw) else raw
