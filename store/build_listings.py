"""Mağaza açıklamalarını store/src/*.json kaynaklarından üretir.

Çıktı (fastlane ile otomatik yüklemeye hazır):
  android/fastlane/metadata/android/<locale>/title.txt, short_description.txt,
                                             full_description.txt, changelogs/1.txt
  ios/fastlane/metadata/<locale>/name.txt, subtitle.txt, promotional_text.txt,
                                 description.txt, keywords.txt

Kullanım:  python store/build_listings.py
Karakter sınırı aşılırsa hata verir ve hiçbir dosya yazmaz.
"""
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "store" / "src"
PLAY_OUT = ROOT / "android" / "fastlane" / "metadata" / "android"
IOS_OUT = ROOT / "ios" / "fastlane" / "metadata"

LIMITS = {
    "play.title": 30,
    "play.short_description": 80,
    "play.full_description": 4000,
    "play.changelog": 500,
    "ios.name": 30,
    "ios.subtitle": 30,
    "ios.promotional_text": 170,
    "ios.description": 4000,
    "ios.keywords": 100,
}


def ios_text(d: dict, key: str) -> str:
    """iOS'ta root kontrolü yok: 11 araç yerine 10. Gerekirse dil dosyası "ios" ile ezer."""
    return d.get("ios", {}).get(key) or d[key].replace("11", "10")


def description(d: dict, platform_features: list, intro: str) -> str:
    lines = [intro, "", d["features_header"]]
    for title, desc in d["f"] + platform_features:
        lines.append(f"• {title}: {desc}")
    lines += ["", d["privacy_header"]]
    lines += [f"• {p}" for p in d["privacy"]]
    lines += ["", d["languages"], "", d["note"]]
    return "\n".join(lines)


def build(d: dict) -> dict:
    return {
        "play.title": d["name"],
        "play.short_description": d["short"],
        "play.full_description": description(d, d["fa"], d["intro"]),
        "play.changelog": d["changelog"],
        "ios.name": d["name"],
        "ios.subtitle": d["subtitle"],
        "ios.promotional_text": ios_text(d, "promo"),
        "ios.description": description(d, d["fi"], ios_text(d, "intro")),
        "ios.keywords": d["keywords"],
    }


def check(lang: str, d: dict, out: dict) -> list:
    errors = []
    for key, limit in LIMITS.items():
        n = len(out[key])
        if n > limit:
            errors.append(f"{lang}: {key} {n}/{limit}")
    # Mağaza kuralı: karşı platformun adı geçmemeli.
    if "android" in out["ios.description"].lower() or "android" in out["ios.keywords"].lower():
        errors.append(f"{lang}: App Store metninde 'Android' geçiyor")
    for word in ("iphone", "ios", "jailbreak"):
        if re.search(rf"\b{word}\b", out["play.full_description"].lower()):
            errors.append(f"{lang}: Play metninde '{word}' geçiyor")
    if ", " in out["ios.keywords"] or out["ios.keywords"].endswith(","):
        errors.append(f"{lang}: anahtar kelimelerde virgülden sonra boşluk olmamalı")
    for word in ("root", "jailbreak", "11 "):
        if re.search(rf"{word}", (out["ios.description"] + out["ios.promotional_text"] + out["ios.keywords"]).lower()):
            errors.append(f"{lang}: App Store metninde '{word.strip()}' geçiyor (iOS'ta root kontrolü yok)")
    if len(d["f"]) != 7 or len(d["fa"]) != 4 or len(d["fi"]) != 3:
        errors.append(f"{lang}: özellik listesi eksik")
    return errors


def main() -> int:
    results, errors = {}, []
    for path in sorted(SRC.glob("*.json")):
        d = json.loads(path.read_text(encoding="utf-8"))
        out = build(d)
        errors += check(path.stem, d, out)
        results[path.stem] = (d, out)

    if errors:
        print("HATA:\n  " + "\n  ".join(errors))
        return 1

    print(f"{'dil':<4} {'başlık':>6} {'kısa':>5} {'Play':>5} {'altb.':>5} {'promo':>5} {'iOS':>5} {'kelime':>6}")
    for lang, (d, out) in results.items():
        play = PLAY_OUT / d["play_locale"]
        ios = IOS_OUT / d["ios_locale"]
        (play / "changelogs").mkdir(parents=True, exist_ok=True)
        ios.mkdir(parents=True, exist_ok=True)
        files = {
            play / "title.txt": out["play.title"],
            play / "short_description.txt": out["play.short_description"],
            play / "full_description.txt": out["play.full_description"],
            play / "changelogs" / "1.txt": out["play.changelog"],
            ios / "name.txt": out["ios.name"],
            ios / "subtitle.txt": out["ios.subtitle"],
            ios / "promotional_text.txt": out["ios.promotional_text"],
            ios / "description.txt": out["ios.description"],
            ios / "keywords.txt": out["ios.keywords"],
        }
        for f, text in files.items():
            f.write_text(text + "\n", encoding="utf-8")
        print(f"{lang:<4} {len(out['play.title']):>6} {len(out['play.short_description']):>5} "
              f"{len(out['play.full_description']):>5} {len(out['ios.subtitle']):>5} "
              f"{len(out['ios.promotional_text']):>5} {len(out['ios.description']):>5} "
              f"{len(out['ios.keywords']):>6}")
    print(f"\n{len(results)} dil yazıldı.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
