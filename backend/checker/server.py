"""Checker backend: runs a question's check.sh and turns its PASS/FAIL lines into JSON."""
import fcntl
import json
import os
import re
import signal
import subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

from paths import question_file

PATH = re.compile(r"^/api/check/([a-zA-Z0-9_-]+)$")
TIMEOUT = 120
# Held (shared) while a check runs, so the env service doesn't stop the cluster under it.
CHECK_LOCK = "/run/dind/kubedrill-check.lock"


def run_check(script):
    fd = os.open(CHECK_LOCK, os.O_RDWR | os.O_CREAT, 0o666)
    try:
        try:
            fcntl.flock(fd, fcntl.LOCK_SH | fcntl.LOCK_NB)
        except BlockingIOError:
            return {"passed": False, "checks": [], "error": "The cluster is stopping. Try again in a moment."}
        return run_locked(script)
    finally:
        os.close(fd)


def parse(out):
    """PASS:/FAIL: lines, each optionally followed by "WHY: <what was found>" and "KIND: constraint"."""
    checks = []
    for line in out.splitlines():
        if line.startswith(("PASS: ", "FAIL: ")):
            checks.append({"ok": line.startswith("PASS: "), "message": line[6:]})
        elif checks and line.startswith("WHY: "):
            checks[-1]["why"] = line[5:][:300]
        elif checks and line.startswith("KIND: "):
            checks[-1]["kind"] = line[6:].strip()
    return checks


def run_locked(script):
    proc = subprocess.Popen(
        ["bash", "-c", 'source /lab/lib.sh; source "$1"', "check", script],
        stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        start_new_session=True)
    try:
        out = proc.communicate(timeout=TIMEOUT)[0].decode(errors="replace")
    except subprocess.TimeoutExpired:
        os.killpg(proc.pid, signal.SIGKILL)
        proc.communicate()
        return {"passed": False, "checks": [], "error": f"check.sh timed out after {TIMEOUT}s"}

    checks = parse(out)
    if not checks:
        return {"passed": False, "checks": [], "error": out[-4000:] or "check.sh reported no checks"}
    return {"passed": proc.returncode == 0 and all(c["ok"] for c in checks), "checks": checks}


class Handler(BaseHTTPRequestHandler):
    def reply(self, status, body):
        data = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_POST(self):
        match = PATH.match(self.path)
        script = question_file(match[1], "check.sh") if match else None
        if not script:
            return self.reply(404, {"passed": False, "checks": [], "error": "This question has no check.sh"})
        self.reply(200, run_check(script))


signal.signal(signal.SIGTERM, lambda *_: os._exit(0))
ThreadingHTTPServer(("", 8000), Handler).serve_forever()
