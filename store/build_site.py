"""Destek ve gizlilik politikası sitesini 12 dilde üretir (docs/ klasörüne).

docs/ klasörü GitHub Pages, Netlify veya herhangi bir statik barındırmada
olduğu gibi yayınlanabilir. Ayarlar: store/config.json

Üretilenler:
  docs/index.html            -> tarayıcı diline göre destek sayfasına yönlendirir
  docs/privacy.html          -> tarayıcı diline göre gizlilik politikasına yönlendirir
  docs/<dil>/index.html      -> destek sayfası (App Store "Support URL")
  docs/<dil>/privacy.html    -> gizlilik politikası ("Privacy Policy URL")
Ayrıca ios/fastlane/metadata/<locale>/{privacy,support}_url.txt yazılır.

Kullanım: python store/build_site.py
"""
import datetime
import html
import json
import pathlib
import shutil

ROOT = pathlib.Path(__file__).resolve().parent.parent
SITE_SRC = ROOT / "store" / "site"
LISTING_SRC = ROOT / "store" / "src"
OUT = ROOT / "docs"
IOS_META = ROOT / "ios" / "fastlane" / "metadata"
CONFIG = json.loads((ROOT / "store" / "config.json").read_text(encoding="utf-8"))
ORDER = ["en", "tr", "de", "es", "fr", "it", "pt", "ru", "ar", "id", "hi", "ja"]
RTL = {"ar"}

CSS = """
:root{--bg:#f4f8f8;--card:#fff;--text:#16302d;--muted:#5b6f6c;--brand:#0e9f8e;--brand2:#0a5f92}
@media (prefers-color-scheme:dark){:root{--bg:#0f1716;--card:#18221f;--text:#e5efed;--muted:#9fb3af}}
*{box-sizing:border-box}
body{margin:0;font-family:system-ui,-apple-system,"Segoe UI",Roboto,"Noto Sans",sans-serif;background:var(--bg);color:var(--text);line-height:1.6}
header{background:linear-gradient(135deg,#1ad6b2,#0a5f92);color:#fff;padding:40px 20px}
header .wrap{display:flex;align-items:center;gap:16px}
header img{width:64px;height:64px;border-radius:16px;box-shadow:0 4px 14px rgba(0,0,0,.2)}
header h1{margin:0;font-size:1.8rem}
header p{margin:4px 0 0;opacity:.92}
.wrap{max-width:760px;margin:0 auto}
main{padding:24px 20px 8px}
section{background:var(--card);border-radius:18px;padding:20px 22px;margin-bottom:16px;box-shadow:0 1px 3px rgba(0,0,0,.06)}
h2{font-size:1.15rem;margin:0 0 8px;color:var(--brand)}
details{border-top:1px solid rgba(127,127,127,.2);padding:10px 0}
details:first-of-type{border-top:0}
summary{cursor:pointer;font-weight:600}
a{color:var(--brand)}
.mail{display:inline-block;margin-top:6px;padding:10px 16px;border-radius:12px;background:var(--brand);color:#fff;text-decoration:none;font-weight:600}
.muted{color:var(--muted);font-size:.9rem}
footer{padding:16px 20px 40px;color:var(--muted);font-size:.85rem}
footer nav{display:flex;flex-wrap:wrap;gap:6px 14px;margin-bottom:10px}
footer nav a{color:var(--muted);text-decoration:none}
footer nav a[aria-current]{color:var(--brand);font-weight:600}
"""


def fill(text: str) -> str:
    return (text.replace("{developer}", CONFIG["developer_name"])
                .replace("{email}", CONFIG["contact_email"])
                .replace("{date}", CONFIG["policy_date"])
                .replace("{year}", str(datetime.date.today().year)))


def e(text: str) -> str:
    return html.escape(fill(text))


def page(lang: str, s: dict, title: str, body: str, current: str, langs: dict) -> str:
    nav = " ".join(
        f'<a href="../{code}/{current}" hreflang="{code}"'
        f'{" aria-current=page" if code == lang else ""}>{html.escape(langs[code]["lang_name"])}</a>'
        for code in ORDER)
    alt = "\n".join(
        f'<link rel="alternate" hreflang="{code}" href="{CONFIG["site_base_url"]}/{code}/{current}">'
        for code in ORDER)
    direction = "rtl" if lang in RTL else "ltr"
    return f"""<!doctype html>
<html lang="{lang}" dir="{direction}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(title)} · PhoneVita</title>
<link rel="icon" href="../assets/icon.png">
{alt}
<style>{CSS}</style>
</head>
<body>
<header><div class="wrap">
<img src="../assets/icon.png" alt="">
<div><h1>{html.escape(title)}</h1><p>PhoneVita · {e(s["tagline"])}</p></div>
</div></header>
<main class="wrap">
{body}
</main>
<footer class="wrap">
<nav>{nav}</nav>
<div><a href="index.html">{e(s["support_link"])}</a> · <a href="privacy.html">{e(s["privacy_link"])}</a></div>
<p>{e(s["footer"])}</p>
</footer>
</body>
</html>
"""


def support_body(s: dict, listing: dict) -> str:
    faq = "\n".join(
        f"<details><summary>{e(q)}</summary><p>{e(a)}</p></details>" for q, a in s["faq"])
    email = html.escape(CONFIG["contact_email"])
    return f"""<section><p>{e(listing["intro"])}</p></section>
<section><h2>{e(s["contact_h"])}</h2><p>{e(s["contact_p"])}</p>
<a class="mail" href="mailto:{email}?subject=PhoneVita">{email}</a></section>
<section><h2>{e(s["faq_h"])}</h2>{faq}</section>"""


def privacy_body(s: dict) -> str:
    parts = [f'<p class="muted">{e(s["updated"])}</p>']
    for heading, text in s["privacy"]:
        parts.append(f"<h2>{e(heading)}</h2><p>{e(text)}</p>")
    return "<section>" + "\n".join(parts) + "</section>"


def redirect(target: str, langs: list) -> str:
    return f"""<!doctype html>
<html><head><meta charset="utf-8"><title>PhoneVita</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<script>
var s={json.dumps(langs)};var l=(navigator.languages||[navigator.language||'en']);
var c='en';for(var i=0;i<l.length;i++){{var x=(l[i]||'').slice(0,2).toLowerCase();if(s.indexOf(x)>=0){{c=x;break;}}}}
location.replace(c+'/{target}');
</script>
<noscript><meta http-equiv="refresh" content="0; url=en/{target}"></noscript>
</head><body><a href="en/{target}">PhoneVita</a></body></html>
"""


def main() -> None:
    langs = {code: json.loads((SITE_SRC / f"{code}.json").read_text(encoding="utf-8")) for code in ORDER}
    listings = {code: json.loads((LISTING_SRC / f"{code}.json").read_text(encoding="utf-8")) for code in ORDER}

    if OUT.exists():
        shutil.rmtree(OUT)
    (OUT / "assets").mkdir(parents=True)
    shutil.copy(ROOT / "assets" / "branding" / "store" / "playstore_icon_512.png", OUT / "assets" / "icon.png")
    (OUT / ".nojekyll").write_text("", encoding="utf-8")

    for code in ORDER:
        s, listing = langs[code], listings[code]
        d = OUT / code
        d.mkdir()
        (d / "index.html").write_text(
            page(code, s, s["support_title"], support_body(s, listing), "index.html", langs), encoding="utf-8")
        (d / "privacy.html").write_text(
            page(code, s, s["privacy_title"], privacy_body(s), "privacy.html", langs), encoding="utf-8")

        ios = IOS_META / listing["ios_locale"]
        ios.mkdir(parents=True, exist_ok=True)
        (ios / "privacy_url.txt").write_text(f'{CONFIG["site_base_url"]}/{code}/privacy.html\n', encoding="utf-8")
        (ios / "support_url.txt").write_text(f'{CONFIG["site_base_url"]}/{code}/\n', encoding="utf-8")

    (OUT / "index.html").write_text(redirect("index.html", ORDER), encoding="utf-8")
    (OUT / "privacy.html").write_text(redirect("privacy.html", ORDER), encoding="utf-8")

    for warn in ("example.com", "example.github.io"):
        if warn in CONFIG["contact_email"] + CONFIG["site_base_url"]:
            print(f"UYARI: store/config.json hâlâ örnek değer içeriyor ({warn}).")
    print(f"Site üretildi: {OUT} ({len(ORDER)} dil)")
    print(f"Play Console gizlilik URL'si: {CONFIG['site_base_url']}/privacy.html")


if __name__ == "__main__":
    main()
