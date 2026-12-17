"""Lists the Kubernetes clusters running in the host's Docker, and stops them.

Runs as its own service, the only one with the host's Docker socket. It can do exactly
two things: list the clusters it recognises, and stop one of those. A request never
names a container: it names a cluster, which is looked up in the current list.
"""
import json
import os
import re
import signal
import socket
import subprocess
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

LABELS = {
    "io.x-k8s.kind.cluster": "kind",
    "k3d.cluster": "k3d",
    "name.minikube.sigs.k8s.io": "minikube",
}
UNITS = {"B": 1, "KiB": 1024, "MiB": 1024**2, "GiB": 1024**3, "TiB": 1024**4}


def classify(container):
    """(type, name) of the cluster a `docker inspect` entry belongs to, or None."""
    config = container.get("Config") or {}
    labels = config.get("Labels") or {}
    for label, kind in LABELS.items():
        if labels.get(label):
            return kind, labels[label]
    # A kubedrill lab keeps its cluster inside its env container.
    project = labels.get("com.docker.compose.project")
    if (project and labels.get("com.docker.compose.service") == "env"
            and config.get("Entrypoint") == ["bash", "/lab/entrypoint.sh"]):
        return "kubedrill", project
    return None


def group(containers, own_project):
    clusters = {}
    for container in containers:
        found = classify(container)
        if not found:
            continue
        kind, name = found
        cluster = clusters.setdefault(f"{kind}:{name}", {
            "id": f"{kind}:{name}", "type": kind, "name": name, "containers": [],
            "current": kind == "kubedrill" and name == own_project,
        })
        cluster["containers"].append(container["Id"])
    return sorted(clusters.values(), key=lambda c: (not c["current"], c["name"]))


def memory_bytes(usage):
    match = re.match(r"\s*([\d.]+)\s*([KMGT]?i?B)", usage or "")
    return int(float(match[1]) * UNITS.get(match[2], 1)) if match else 0


def docker(*args, timeout=30):
    return subprocess.run(["docker", *args], capture_output=True, text=True, timeout=timeout, check=True).stdout


def running():
    ids = docker("ps", "-q", "--no-trunc").split()
    if not ids:
        return []
    containers = json.loads(docker("inspect", *ids))
    own = next((c for c in containers if c["Id"].startswith(socket.gethostname())), None)
    project = ((own or {}).get("Config", {}).get("Labels") or {}).get("com.docker.compose.project")
    return group(containers, project)


def listing():
    clusters = running()
    ids = [i for c in clusters for i in c["containers"]]
    stats = {}
    if ids:
        out = docker("stats", "--no-stream", "--no-trunc", "--format", "{{json .}}", *ids)
        for line in out.splitlines():
            row = json.loads(line)
            stats[row["ID"]] = (float(row["CPUPerc"].rstrip("%") or 0), memory_bytes(row["MemUsage"]))
    return [{
        "id": c["id"], "type": c["type"], "name": c["name"], "current": c["current"],
        "cpu": round(sum(stats.get(i, (0, 0))[0] for i in c["containers"]) / 100, 1),
        "memory": sum(stats.get(i, (0, 0))[1] for i in c["containers"]),
    } for c in clusters]


class Handler(BaseHTTPRequestHandler):
    def reply(self, status, body):
        data = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path != "/api/clusters":
            return self.reply(404, {"error": "Not found"})
        try:
            self.reply(200, {"clusters": listing()})
        except (subprocess.SubprocessError, OSError, ValueError) as exc:
            self.reply(503, {"error": f"Could not read from Docker: {exc}"})

    def do_POST(self):
        if self.path != "/api/clusters/stop":
            return self.reply(404, {"error": "Not found"})
        try:
            wanted = json.loads(self.rfile.read(min(int(self.headers["Content-Length"]), 4096)))["id"]
        except (ValueError, TypeError, KeyError):
            return self.reply(400, {"error": "Expected {\"id\": ...}"})
        try:
            cluster = next((c for c in running() if c["id"] == wanted), None)
            if not cluster:
                return self.reply(404, {"error": "That cluster is not running"})
            if cluster["current"]:
                return self.reply(409, {"error": "This is the cluster of the app you are using"})
            docker("stop", "-t", "30", *cluster["containers"], timeout=180)
        except subprocess.CalledProcessError as exc:
            return self.reply(503, {"error": exc.stderr.strip()[-500:] or "docker stop failed"})
        except (subprocess.SubprocessError, OSError, ValueError) as exc:
            return self.reply(503, {"error": str(exc)})
        self.reply(200, {"ok": True})


if __name__ == "__main__":
    signal.signal(signal.SIGTERM, lambda *_: os._exit(0))
    ThreadingHTTPServer(("", 8000), Handler).serve_forever()
