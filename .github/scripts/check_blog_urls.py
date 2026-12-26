"""Check the production Jekyll output without making network requests."""
from pathlib import Path
from xml.etree import ElementTree as ET

site = Path("_site")
origin = "https://lmmsoft.github.io"


def read_page(path):
    return (site / path.lstrip("/") / "index.html").read_text(encoding="utf-8")


rss = ET.parse(site / "feed.xml").getroot().find("channel")
assert rss.findtext("link") == origin + "/"
assert rss.find("{http://www.w3.org/2005/Atom}link").get("href") == origin + "/feed.xml"
paths = set()
for item in rss.findall("item"):
    url = item.findtext("link")
    assert url.startswith(origin + "/") and "//" not in url[len(origin):], url
    # Old IDs must stay byte-for-byte stable even though navigation URLs changed.
    assert item.findtext("guid") == origin + "/" + url[len(origin):], url
    assert item.find("guid").get("isPermaLink") == "false", url
    paths.add(url[len(origin):])

atom = ET.parse(site / "feed.atom").getroot()
ns = "{http://www.w3.org/2005/Atom}"
assert atom.findtext(ns + "id") == origin + "//feed.atom"
assert atom.find(ns + "link[@rel='self']").get("href") == origin + "/feed.atom"
assert atom.find(ns + "link[@rel='alternate']").get("href") == origin + "/"
entries = atom.findall(ns + "entry")
assert entries and all(e.findtext(ns + "id").startswith(origin + "//") for e in entries)
assert {e.find(ns + "link[@rel='alternate']").get("href") for e in entries} == {origin + p for p in paths}

assert "/2025_plan_ai/" in paths
for path in paths | {"/guestbook/"}:
    html = read_page(path)
    head = html.split("</head>", 1)[0]
    assert f'<link rel="canonical" href="{origin}{path}">' in head, path
    for key in ("og:url", "twitter:url"):
        assert f'"{key}" content="{origin}{path}"' in head, path
    assert "history.replaceState" in head and "giscus.app/client.js" not in head, path

for old, new in (("/review-2013-q3-q4/", "/2013q3q4/"),
                 ("/blog/2011/11/04/hello-world/", "/use-workpress-in-sae/")):
    html = read_page(old)
    assert new in paths and f'rel="canonical" href="{origin}{new}"' in html, old
    assert f'href="{new}"' in html and "giscus.app/client.js" not in html, old

print(f"Verified {len(paths)} post URLs, subscription IDs and two old permalinks")
