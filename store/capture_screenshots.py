"""Android emülatöründen 12 dilde ham ekran görüntüsü çeker.

Önkoşul: çalışan bir emülatör (1080x2400, ör. Pixel 7) ve iki release APK:
  flutter build apk --release --dart-define=SCREENSHOT=true      -> android modu
  flutter build apk --release --dart-define=SCREENSHOT_IOS=true -> ios modu

Kullanım:
  python store/capture_screenshots.py <android.apk|-> <iosmode.apk|-> [dil ...]   ('-' o modu atlar)
Çıktı: store/screenshots/raw/<android|ios>/<dil>/NN_<ekran>.png
Not: koordinatlar 1080x2400 ekrana göredir.
"""
import os
import pathlib
import subprocess
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parent.parent
RAW = ROOT / "store" / "screenshots" / "raw"
PKG = "com.phonevita.app"
ADB = os.path.join(os.environ.get("LOCALAPPDATA", ""), "Android", "Sdk", "platform-tools", "adb.exe")
LOCALES = {"en": "en-US", "tr": "tr-TR", "de": "de-DE", "es": "es-ES", "fr": "fr-FR", "it": "it-IT",
           "pt": "pt-BR", "ru": "ru-RU", "ar": "ar", "id": "id-ID", "hi": "hi-IN", "ja": "ja-JP"}

# Ana ekran kart merkezleri (soldan sağa dil için). "top": sayfa başı, "bottom": en alta kaydırılmış.
CARDS = {
    "speaker": ("top", 280, 660), "pixel": ("top", 797, 660), "screen": ("top", 280, 1200),
    "mic": ("bottom", 282, 400), "sensor": ("bottom", 797, 940),
    "battery": ("bottom", 282, 1480), "hardware": ("bottom", 797, 1480), "root": ("bottom", 282, 2020),
}

SHOTS = {
    "android": ["home", "speaker", "touch", "root", "sensors", "pixel"],
    "ios": ["home", "speaker", "touch", "sensors", "mic", "pixel"],
}


def adb(*args, out=None):
    return subprocess.run([ADB, *args], check=True, stdout=out or subprocess.DEVNULL,
                          stderr=subprocess.DEVNULL)


def shell(cmd: str):
    adb("shell", cmd)


def tap(x, y, rtl=False):
    shell(f"input tap {1080 - x if rtl else x} {y}")


def launch():
    shell(f"am force-stop {PKG}")
    shell(f"am start -W -n {PKG}/.MainActivity")
    time.sleep(2.2)


def to_bottom():
    for _ in range(2):
        shell("input swipe 540 2000 540 300 300")
        time.sleep(0.4)
    time.sleep(1.2)


def open_card(name, rtl):
    where, x, y = CARDS[name]
    launch()
    if where == "bottom":
        to_bottom()
    tap(x, y, rtl)
    time.sleep(1.6)


def capture(path: pathlib.Path):
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "wb") as f:
        adb("exec-out", "screencap", "-p", out=f)


def shoot(name, rtl):
    if name == "home":
        launch()
    elif name == "speaker":
        open_card("speaker", rtl)
        tap(540, 1300)          # Temizlemeyi Başlat
        time.sleep(2.5)
    elif name == "touch":
        open_card("screen", rtl)
        tap(540, 450)           # Dokunmatik Testi
        time.sleep(1.5)
        # Kenarlardan uzak dur: kenardan kaydırma Android'de "geri" hareketi sayılır.
        for y in (420, 640, 860, 1080):
            shell(f"input swipe 160 {y} 920 {y} 500")
        shell("input swipe 160 1300 640 1300 400")
        shell("input swipe 200 1500 200 2150 500")
        shell("input swipe 880 1500 880 1950 500")
        time.sleep(0.8)
    elif name == "mic":
        open_card("mic", rtl)
        tap(540, 1040)          # Kaydı Başlat
        time.sleep(1.8)
    elif name == "sensors":
        open_card("sensor", rtl)
        time.sleep(1.0)
    elif name == "pixel":
        open_card("pixel", rtl)
    elif name == "root":
        open_card("root", rtl)
        time.sleep(2.5)         # tarama animasyonu
    elif name in ("hardware", "battery"):
        open_card(name, rtl)
        time.sleep(1.0)


def prepare_device():
    shell("settings put global sysui_demo_allowed 1")
    for c in ["enter", "clock -e hhmm 0941", "battery -e level 100 -e plugged false",
              "network -e wifi show -e level 4 -e mobile show -e level 4 -e datatype none",
              "notifications -e visible false"]:
        shell(f"am broadcast -a com.android.systemui.demo -e command {c}")
    # Sensör ekranı canlı görünsün diye sanal sensör değerleri
    for args in (["sensor", "set", "acceleration", "1.2:9.6:1.5"],
                 ["sensor", "set", "magnetic-field", "18.5:-12.0:-41.0"],
                 ["sensor", "set", "gyroscope", "0.03:-0.02:0.01"]):
        subprocess.run([ADB, "emu", *args], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(1)
    apks = {"android": sys.argv[1], "ios": sys.argv[2]}
    langs = sys.argv[3:] or list(LOCALES)
    prepare_device()
    for mode, apk in apks.items():
        if apk == "-":  # bu modu atla
            continue
        adb("install", "-r", apk)
        shell(f"pm grant {PKG} android.permission.RECORD_AUDIO")
        shell(f"pm grant {PKG} android.permission.CAMERA")
        for lang in langs:
            shell(f"cmd locale set-app-locales {PKG} --locales {LOCALES[lang]}")
            time.sleep(0.5)
            for i, name in enumerate(SHOTS[mode], 1):
                shoot(name, rtl=(lang == "ar"))
                capture(RAW / mode / lang / f"{i:02d}_{name}.png")
            print(f"{mode}/{lang} tamam", flush=True)
    shell(f"cmd locale set-app-locales {PKG} --locales ''")
    shell(f"am force-stop {PKG}")


if __name__ == "__main__":
    main()
