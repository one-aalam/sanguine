"""Searches Wikipedia as you type. Sends what you type to en.wikipedia.org."""
import html
import json
import re
import sys
import urllib.parse
import urllib.request


def main():
    query = json.loads(sys.argv[1]).get("query", "").strip()
    if len(query) < 2:
        print('{"items":[]}')
        return
    address = "https://en.wikipedia.org/w/rest.php/v1/search/page?" + urllib.parse.urlencode({"q": query, "limit": 8})
    request = urllib.request.Request(address, headers={"User-Agent": "sanguine-example/0.1"})
    try:
        with urllib.request.urlopen(request, timeout=6) as answer:
            pages = json.load(answer).get("pages", [])
    except OSError:
        print(json.dumps({"error": "Couldn't reach Wikipedia. Check your connection."}))
        return
    items = []
    for page in pages:
        link = "https://en.wikipedia.org/wiki/" + urllib.parse.quote(page["key"])
        words = html.unescape(re.sub(r"<[^>]+>", "", page.get("excerpt") or ""))
        items.append({
            "id": page["key"],
            "title": page["title"],
            "subtitle": page.get("description") or "",
            "detail": f"{page['title']}\n\n{words}…",
            "icon": "book",
            "actions": [
                {"title": "Read", "type": "url", "value": link},
                {"title": "Copy Link", "type": "copy", "value": link},
            ],
        })
    print(json.dumps({"items": items}))


main()
