"""Checks that the questions (their own image) fit the lab that is about to run them.

The questions are scripts that run as root against the lab, and they lean on its helpers
(lib.sh, the shared files in questions/_shared, the tools on the node image). So every pack
carries questions/manifest.json:

    contentVersion  the version of the pack, shown to people
    format          the contract with the lab. Bumped when a change to lib.sh, to the helpers
                    or to the node image could break questions that are already written
    requires.lab    the oldest lab that can run it
    requires.nodeImages  the node images its scenarios were written for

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


def verify(root, lab_version, node_image):
    """The manifest of the pack in root, after checking it. Raises ContentError."""
    manifest = load(root)
    check(manifest, lab_version, node_image)
    return manifest


def lab_version(path="/lab/VERSION"):
    try:
        with open(path) as f:
            return f.read().strip()
    except OSError:
        raise ContentError(f"Could not read the lab version ({path}).")
