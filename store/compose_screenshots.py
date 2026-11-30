"""Ham ekran görüntülerinden başlıklı mağaza görselleri üretir (12 dil).

Girdi : store/screenshots/raw/<android|ios>/<dil>/NN_<ekran>.png  (capture_screenshots.py)
        store/site/<dil>.json -> "captions", "tagline"
Çıktı :
  Google Play (1080x1920):
    android/fastlane/metadata/android/<locale>/images/phoneScreenshots/NN.png
    android/fastlane/metadata/android/<locale>/images/featureGraphic.png (1024x500)
    android/fastlane/metadata/android/<locale>/images/icon.png (512x512)
  App Store (iPhone 6.7"/6.9", 1290x2796):
    ios/fastlane/screenshots/<locale>/NN_<ekran>.png

Çizim, karmaşık yazı sistemlerini (Arapça, Hintçe, Japonca) doğru göstermek için
başsız (headless) Chrome ile yapılır.

Kullanım: python store/compose_screenshots.py [dil ...]
"""
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
RAW = ROOT / "store" / "screenshots" / "raw"
SITE = ROOT / "store" / "site"
LISTING = ROOT / "store" / "src"
PLAY = ROOT / "android" / "fastlane" / "metadata" / "android"
IOS = ROOT / "ios" / "fastlane" / "screenshots"
ICON = ROOT / "assets" / "branding" / "store" / "playstore_icon_512.png"
CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
ORDER = ["en", "tr", "de", "es", "fr", "it", "pt", "ru", "ar", "id", "hi", "ja"]

SIZES = {"android": (1080, 1920), "ios": (1290, 2796)}
# Telefon çerçevesinin görsel genişliğine oranı (iPhone görseli daha uzun olduğu için daha geniş)
PHONE_WIDTH = {"android": 0.80, "ios": 0.88}
# Ham görüntüden kırpılacak kısımlar (1080x2400): durum çubuğu ve alt hareket çubuğu
CROP_TOP, CROP_BOTTOM = 110, 70

FONT = ('"Segoe UI", "Nirmala UI", "Yu Gothic UI", "Meiryo", "Noto Sans", system-ui, sans-serif')


def render(html: str, size: tuple, out: pathlib.Path, tmp: pathlib.Path) -> None:
    page = tmp / "page.html"
    page.write_text(html, encoding="utf-8")
    shot = tmp / "shot.png"
    if shot.exists():
        shot.unlink()
    subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--hide-scrollbars",
                    "--force-device-scale-factor=1", f"--window-size={size[0]},{size[1]}",
                    f"--screenshot={shot}", page.as_uri()],
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True, timeout=60)
    out.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy(shot, out)


def screenshot_html(caption: str, image: pathlib.Path, size: tuple, rtl: bool, width: float) -> str:
    w, h = size
    phone_w = round(w * width)
    bezel = round(w * 0.022)
    radius = round(w * 0.075)
    inner_w = phone_w - 2 * bezel
    shown_h = 2400 - CROP_TOP - CROP_BOTTOM
    scale = inner_w / 1080
    inner_h = round(shown_h * scale)
    font = round(w * 0.066)
    return f"""<!doctype html><html dir="{'rtl' if rtl else 'ltr'}"><head><meta charset="utf-8"><style>
html,body{{margin:0;width:{w}px;height:{h}px;overflow:hidden}}
body{{background:linear-gradient(160deg,#1ad6b2 0%,#0e9f8e 45%,#0a5f92 100%);font-family:{FONT};position:relative}}
body:before{{content:"";position:absolute;inset:0;background:radial-gradient(circle at 20% 8%,rgba(255,255,255,.35),transparent 55%)}}
.cap{{position:absolute;left:{round(w*0.07)}px;right:{round(w*0.07)}px;top:{round(h*0.055)}px;height:{round(font*2.6)}px;
 display:flex;align-items:center;justify-content:center;text-align:center;color:#fff;font-weight:700;
 font-size:{font}px;line-height:1.2;text-shadow:0 2px 12px rgba(0,0,0,.15)}}
.phone{{position:absolute;left:{(w - phone_w) // 2}px;top:{round(h*0.055 + font*2.6 + h*0.04)}px;width:{phone_w}px;
 background:#0c1414;border-radius:{radius}px;padding:{bezel}px;box-shadow:0 30px 80px rgba(0,0,0,.35)}}
.screen{{width:{inner_w}px;height:{inner_h}px;border-radius:{radius - bezel}px;overflow:hidden;position:relative;background:#fff}}
.screen img{{position:absolute;left:0;top:{-round(CROP_TOP*scale)}px;width:{inner_w}px}}
</style></head><body>
<div class="cap">{caption}</div>
<div class="phone"><div class="screen"><img src="{image.as_uri()}"></div></div>
</body></html>"""


def feature_html(tagline: str, rtl: bool) -> str:
    return f"""<!doctype html><html dir="{'rtl' if rtl else 'ltr'}"><head><meta charset="utf-8"><style>
html,body{{margin:0;width:1024px;height:500px;overflow:hidden}}
body{{background:linear-gradient(135deg,#1ad6b2,#0a5f92);font-family:{FONT};display:flex;align-items:center;
 justify-content:center;gap:48px;color:#fff;position:relative}}
body:before{{content:"";position:absolute;inset:0;background:radial-gradient(circle at 15% 10%,rgba(255,255,255,.3),transparent 60%)}}
img{{width:230px;height:230px;border-radius:52px;box-shadow:0 18px 50px rgba(0,0,0,.25);position:relative}}
.t{{position:relative;max-width:560px}}
h1{{margin:0;font-size:96px;font-weight:700;letter-spacing:-1px;direction:ltr;unicode-bidi:isolate}}
p{{margin:8px 0 0;font-size:38px;opacity:.95}}
</style></head><body><img src="{ICON.as_uri()}"><div class="t"><h1>PhoneVita</h1><p>{tagline}</p></div></body></html>"""


def main() -> None:
    langs = sys.argv[1:] or ORDER
    tmp = pathlib.Path(tempfile.mkdtemp(prefix="pv_shots_"))
    try:
        for lang in langs:
            site = json.loads((SITE / f"{lang}.json").read_text(encoding="utf-8"))
            listing = json.loads((LISTING / f"{lang}.json").read_text(encoding="utf-8"))
            rtl = lang == "ar"
            play_dir = PLAY / listing["play_locale"] / "images"
            ios_dir = IOS / listing["ios_locale"]
            for d in (play_dir / "phoneScreenshots", ios_dir):
                if d.exists():
                    shutil.rmtree(d)

            for mode in ("android", "ios"):
                for raw in sorted((RAW / mode / lang).glob("*.png")):
                    num, name = raw.stem.split("_", 1)
                    caption = site["captions"][name]
                    if mode == "ios":  # iOS'ta 10 araç var (root kontrolü yok)
                        caption = site.get("captions_ios", {}).get(name) or caption.replace("11", "10")
                    if mode == "android":
                        out = play_dir / "phoneScreenshots" / f"{num}.png"
                    else:
                        out = ios_dir / f"{num}_{name}.png"
                    render(screenshot_html(caption, raw, SIZES[mode], rtl, PHONE_WIDTH[mode]), SIZES[mode], out, tmp)

            render(feature_html(site["tagline"], rtl), (1024, 500), play_dir / "featureGraphic.png", tmp)
            shutil.copy(ICON, play_dir / "icon.png")
            print(f"{lang} tamam", flush=True)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    main()
