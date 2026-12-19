"""Checks that the questions (their own image) fit the lab that is about to run them.

The questions are scripts that run as root against the lab, and they lean on its helpers
(lib.sh, the shared files in questions/_shared, the tools on the node image). So every pack
carries questions/manifest.json:

    contentVersion  the version of the pack, shown to people
    format          the contract with the lab. Bumped when a change to lib.sh, to the helpers
                    or to the node image could break questions that are already written
    requires.lab    the oldest lab that can run it
    requires.nodeImages  the node images its scenarios were written for
    aliases         optional, {"old-id": "new-id"}: a renamed question keeps its saved progress
                    and its old URL. Targets must be in index.json; no chains, no cycles

The lab names the formats it can run in FORMATS. A pack it can't run is refused with a
message, instead of failing in the middle of a scenario.
"""
import json
import os
import re

FORMATS = (1,)
SEMVER = re.compile(r"^\d+\.\d+\.\d+$")


class ContentError(Exception):
    pass


def version_tuple(text):
    if not isinstance(text, str) or not SEMVER.fullmatch(text):
        raise ContentError(f"{text!r} is not a version like 1.2.3")
    return tuple(int(part) for part in text.split("."))


def load(root):
    path = os.path.join(root, "manifest.json")
    try:
        with open(path) as f:
            manifest = json.load(f)
    except FileNotFoundError:
        raise ContentError(f"The questions have no manifest.json ({path}). They are not a pack this lab can run.")
    except (OSError, ValueError) as exc:
        raise ContentError(f"Could not read {path}: {exc}")
    if not isinstance(manifest, dict):
        raise ContentError(f"{path} is not an object")
    return manifest


def check(manifest, lab_version, node_image, formats=FORMATS):
    """Raises ContentError, saying what to do, unless the pack fits this lab."""
    version = manifest.get("contentVersion")
    version_tuple(version)
    fmt = manifest.get("format")
    if not isinstance(fmt, int) or isinstance(fmt, bool):
        raise ContentError("The questions pack has no format number.")
    if fmt not in formats:
        want = ", ".join(str(f) for f in formats)
        if fmt > max(formats):
            raise ContentError(f"Questions {version} use format {fmt}; this lab ({lab_version}) runs format {want}. "
                               "Update the lab: run update.sh.")
        raise ContentError(f"Questions {version} use format {fmt}, which this lab ({lab_version}) no longer runs "
                           f"(format {want}). Use a newer questions pack.")
    requires = manifest.get("requires") or {}
    oldest = requires.get("lab")
    if oldest is not None and version_tuple(oldest) > version_tuple(lab_version):
        raise ContentError(f"Questions {version} need lab {oldest} or newer; this is {lab_version}. Run update.sh.")
    images = requires.get("nodeImages")
    if images is not None and node_image not in images:
        raise ContentError(f"Questions {version} are written for the node image {', '.join(images)}; "
                           f"this lab runs {node_image}.")


QUESTION_ID = re.compile(r"^[a-zA-Z0-9][a-zA-Z0-9_-]*-[0-9]+-[a-zA-Z0-9_-]+$")


def alias_problems(manifest, ids=None):
    """(aliases, problems): old id -> current id, and one line for everything wrong with the map.

    A missing key, null and {} all mean no aliases. ids are the ids in index.json; without them
    the targets are not looked up. Same rules as internal/content in Go."""
    raw = manifest.get("aliases")
    if raw is None:
        return {}, []
    if not isinstance(raw, dict):
        return {}, ['The questions pack\'s "aliases" is not an object.']
    found = []
    good = {}
    for old, target in sorted(raw.items()):
        if not isinstance(target, str):
            found.append(f"aliases: {old!r} must map to an id (a string), not {target!r}")
        elif not QUESTION_ID.fullmatch(old):
            found.append(f"aliases: {old!r} is not a valid question id")
        elif not QUESTION_ID.fullmatch(target):
            found.append(f"aliases: {old} -> {target!r}: the target is not a valid question id")
        elif old == target:
            found.append(f"aliases: {old} points at itself")
        else:
            good[old] = target
    known = set(ids) if ids is not None else None
    for old, target in good.items():
        if target in good:
            kind = "a cycle" if good[target] == old else "a chain: point it at the final id"
            found.append(f"aliases: {old} -> {target} -> {good[target]} is {kind}")
        if known is not None:
            if old in known:
                found.append(f"aliases: {old} is still in index.json, so it is not an old id")
            if target not in known:
                found.append(f"aliases: {old} -> {target}: {target} is not in index.json")
    return good, found


def resolve(aliases, qid):
    """The current id of a question: the id itself, unless it was renamed."""
    return aliases.get(qid, qid)


def verify(root, lab_version, node_image):
    """The manifest of the pack in root, after checking it. Raises ContentError."""
    manifest = load(root)
    check(manifest, lab_version, node_image)
    try:
        with open(os.path.join(root, "index.json")) as f:
            ids = [q.get("id") for q in json.load(f) if isinstance(q, dict)]
    except (OSError, ValueError, TypeError):
        ids = None
    _, found = alias_problems(manifest, ids)
    if found:
        raise ContentError(f"Questions {manifest['contentVersion']}: {found[0]}")
    return manifest


def lab_version(path="/lab/VERSION"):
    try:
        with open(path) as f:
            return f.read().strip()
    except OSError:
        raise ContentError(f"Could not read the lab version ({path}).")
