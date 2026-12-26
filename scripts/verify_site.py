#!/usr/bin/env python3
"""Verify the generated site's small, migration-safe compatibility contract."""

from __future__ import annotations

import argparse
from html.parser import HTMLParser
from pathlib import Path
import sys
import xml.etree.ElementTree as ET
from urllib.parse import unquote, urlsplit


ORIGIN = "https://lmmsoft.github.io"
ATOM = "{http://www.w3.org/2005/Atom}"
REQUIRED_PATHS = (
    "guestbook/index.html",
    "index.html",
    "404.html",
    "archives/index.html",
    "category/index.html",
    "tags/index.html",
    "travel/index.html",
    "feed.xml",
    "feed.atom",
    "images/favicon.ico",
)


class PageSignals(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.atom_links: list[str] = []
        self.article_links: list[str] = []
        self.article_list_depth = 0

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        values = dict(attrs)
        if tag == "ul" and (self.article_list_depth or "travel-posts-list" in (values.get("class") or "").split()):
            self.article_list_depth += 1
        if tag == "a" and values.get("href") and self.article_list_depth:
            self.article_links.append(values["href"] or "")
        if tag == "link" and values.get("rel") == "alternate" and values.get("type") == "application/atom+xml":
            self.atom_links.append(values.get("href") or "")

    def handle_endtag(self, tag: str) -> None:
        if tag == "ul" and self.article_list_depth:
            self.article_list_depth -= 1


def parse_page(path: Path) -> PageSignals:
    parser = PageSignals()
    parser.feed(path.read_text(encoding="utf-8"))
    return parser


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("site", nargs="?", default="_site", type=Path)
    args = parser.parse_args()
    site = args.site.resolve()
    errors: list[str] = []

    for relative in REQUIRED_PATHS:
        if not (site / relative).is_file():
            errors.append(f"缺少兼容路径: /{relative}")

    feeds: dict[str, ET.Element] = {}
    for name in ("feed.xml", "feed.atom"):
        path = site / name
        if path.is_file():
            try:
                feeds[name] = ET.parse(path).getroot()
            except ET.ParseError as error:
                errors.append(f"/{name} 不是有效 XML: {error}")

    if "feed.xml" in feeds:
        root = feeds["feed.xml"]
        self_links = [
            node.attrib.get("href")
            for node in root.findall("./channel/{http://www.w3.org/2005/Atom}link")
            if node.attrib.get("rel") == "self"
        ]
        expected = ORIGIN + "/feed.xml"
        if self_links != [expected]:
            errors.append(f"RSS self link 应为 {expected}，实际为 {self_links}")

        items = root.findall("./channel/item")
        if not items:
            errors.append("RSS 无文章")
        for item in items:
            link = item.findtext("link", "")
            path = link.removeprefix(ORIGIN)
            if not link.startswith(ORIGIN + "/") or "//" in path:
                errors.append(f"RSS 文章链接错误: {link}")
            # Existing readers key articles by the original double-slash ID.
            if item.findtext("guid") != ORIGIN + "/" + path:
                errors.append(f"RSS GUID 已改变: {link}")

    if "feed.atom" in feeds:
        atom = feeds["feed.atom"]
        if atom.findtext(ATOM + "id") != ORIGIN + "//feed.atom":
            errors.append("Atom feed ID 已改变")
        entries = atom.findall(ATOM + "entry")
        if not entries or any(not (e.findtext(ATOM + "id") or "").startswith(ORIGIN + "//") for e in entries):
            errors.append("Atom 文章 ID 缺失或格式改变")

    home = site / "index.html"
    if home.is_file() and parse_page(home).atom_links != [ORIGIN + "/feed.atom"]:
        errors.append("首页 Atom 订阅地址错误")

    pages = [site / "guestbook/index.html"]
    travel = site / "travel/index.html"
    if travel.is_file():
        signals = parse_page(travel)
        if not signals.article_links:
            errors.append("旅行页没有生成任何相关文章链接")
        for link in signals.article_links:
            parsed = urlsplit(link)
            if parsed.scheme or parsed.netloc or not parsed.path.startswith("/") or parsed.path == "/":
                errors.append(f"旅行页相关文章不是站内链接: {link}")
                continue
            target = (site / unquote(parsed.path).lstrip("/")).resolve()
            if not target.is_relative_to(site):
                errors.append(f"旅行页相关文章越出站点目录: {link}")
                continue
            if not target.is_file() and not (target / "index.html").is_file():
                errors.append(f"旅行页相关文章目标不存在: {link}")
            elif len(pages) == 1:
                pages.append(target if target.is_file() else target / "index.html")

    # Check actual comment entry points, not incidental snippets in article text.
    embeds = set()
    for page in pages:
        if not page.is_file():
            continue
        html = page.read_text(encoding="utf-8")
        disqus = 'id="disqus_thread"' in html and "disqus.com/embed.js" in html
        giscus = 'src="https://giscus.app/client.js"' in html
        if disqus == giscus:
            errors.append(f"{page.relative_to(site)} 必须且只能加载一种评论组件")
        embeds.add((disqus, giscus))
    if len(embeds) > 1:
        errors.append("留言簿和文章使用了不同的评论组件")

    if errors:
        print("兼容性验证失败:", file=sys.stderr)
        for error in errors:
            print(f"- {error}", file=sys.stderr)
        return 1

    print(f"兼容性验证通过: {len(REQUIRED_PATHS)} 个固定入口、2 个 feed、旅行文章链接和评论嵌入")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
