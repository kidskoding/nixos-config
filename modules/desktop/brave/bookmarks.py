import hashlib
import json
import os
import sys
import tempfile
import uuid
from itertools import count
from operator import itemgetter
from pathlib import Path

root = Path(sys.argv[1])
profiles = {
    "Default": ("Personal", None),
    "Profile 1": ("UIUC", 2),
    "Profile 2": ("Agentic AI", 3),
}


def initialized():
    return any(
        os.path.lexists(root / name)
        for name in ("Local State", "SingletonLock", *profiles)
    )


def bookmarks(links):
    ids = count(1)
    namespace = uuid.uuid5(uuid.uuid5(uuid.NAMESPACE_DNS, "chromium.org"), "bookmarks")

    def node(name, key=None, url=None):
        guid = uuid.uuid5(namespace, key) if key else uuid.uuid4()
        props = (
            {"type": "url", "url": url} if url else {"type": "folder", "children": []}
        )
        return dict(id=str(next(ids)), guid=str(guid), name=name, **props)

    roots = {
        "bookmark_bar": node("Bookmarks bar", "bookmark_bar"),
        "other": node("Other bookmarks", "other_bookmarks"),
        "synced": node("Mobile bookmarks", "mobile_bookmarks"),
    }
    folder = node("Zen Essentials")
    folder["children"] = [node(link["title"], url=link["url"]) for link in links]
    roots["bookmark_bar"]["children"].append(folder)

    def encode(item):
        return (
            item["id"].encode()
            + item["name"].encode("utf-16le")
            + item["type"].encode()
            + item.get("url", "").encode()
            + b"".join(map(encode, item.get("children", [])))
        )

    data = b"".join(map(encode, roots.values()))
    return {
        "version": 1,
        "roots": roots,
        "checksum": hashlib.md5(data, usedforsecurity=False).hexdigest(),
        "checksum_sha256": hashlib.sha256(data).hexdigest(),
    }


def seed_profiles(stage):
    pins = json.loads((root / "zen-essentials.json").read_text())
    essentials = [p for p in pins.values() if p["isEssential"] and p["url"]]
    essentials.sort(key=itemgetter("position"))
    cache = {}

    for avatar, directory in enumerate(profiles, 26):
        name, container = profiles[directory]
        path = stage / directory
        path.mkdir()
        links = [p for p in essentials if p["container"] == container]
        profile = {"name": name, "using_default_name": False}
        prefs = {"profile": profile, "bookmark_bar": {"show_on_all_tabs": True}}
        (path / "Preferences").write_text(json.dumps(prefs))
        (path / "Bookmarks").write_text(json.dumps(bookmarks(links)))
        cache[directory] = {
            "name": name,
            "is_using_default_name": False,
            "avatar_icon": f"chrome://theme/IDR_PROFILE_AVATAR_{avatar}",
        }

    state = {
        "info_cache": cache,
        "profiles_order": list(profiles),
        "last_used": "Default",
    }
    (stage / "Local State").write_text(json.dumps({"profile": state}))


if not initialized():
    os.umask(0o077)
    with tempfile.TemporaryDirectory(dir=root) as tmp:
        stage = Path(tmp)
        seed_profiles(stage)
        if not initialized():
            for name in (*profiles, "Local State"):
                (stage / name).rename(root / name)
