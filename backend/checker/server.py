"""Checker backend: runs a question's check.sh and turns its PASS/FAIL lines into JSON."""
import json
import os
import re
import signal
import subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

# "<category>-<number>-<slug>"; the files live in /questions/<category>/<id>/
PATH = re.compile(r"^/api/check/(([a-zA-Z0-9][a-zA-Z0-9_-]*?)-[0-9]+-[a-zA-Z0-9_-]+)$")
TIMEOUT = 120


def run_check(script):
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

    checks = [{"ok": line.startswith("PASS: "), "message": line[6:]}
              for line in out.splitlines() if line.startswith(("PASS: ", "FAIL: "))]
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
        script = f"/questions/{match[2]}/{match[1]}/check.sh" if match else None
        if not script or not os.path.isfile(script):
            return self.reply(404, {"passed": False, "checks": [], "error": "This question has no check.sh"})
        self.reply(200, run_check(script))


signal.signal(signal.SIGTERM, lambda *_: os._exit(0))
ThreadingHTTPServer(("", 8000), Handler).serve_forever()
