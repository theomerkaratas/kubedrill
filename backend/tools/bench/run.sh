#!/usr/bin/env bash
# Runs one k6 workload against one container and reports throughput, latency, and the container's
# CPU and memory (sampled with docker stats every second while the load runs).
#
#   bash backend/tools/bench/run.sh <label> <container> <k6 script> [k6 args...]
#
# The container must publish its port 8000 on $PORT (default 58000). Needs k6 and docker.
# The checker workload needs a question that passes without a cluster: run the checker image with
#   -v "$PWD/backend/tools/bench/questions:/questions:ro" -v <volume>:/run/dind
# The run fails if any request fails or any check() of the workload does.
set -euo pipefail
label=$1 container=$2 script=$3
shift 3
PORT=${PORT:-58000}
out=$(mktemp -d)

( while :; do docker stats --no-stream --format '{{.CPUPerc}} {{.MemUsage}}' "$container" >> "$out/stats" 2>/dev/null || break; done ) &
sampler=$!
BASE="http://localhost:$PORT" k6 run --quiet --summary-export "$out/summary.json" "$@" "$script" >"$out/k6.log" 2>&1 || { cat "$out/k6.log"; kill $sampler; exit 1; }
kill $sampler 2>/dev/null || true

python3 - "$label" "$out" <<'PY'
import json, re, sys
label, out = sys.argv[1:]
m = json.load(open(f"{out}/summary.json"))["metrics"]
d = m["http_req_duration"]
cpu, mem = [], []
for line in open(f"{out}/stats"):
    p = line.split()
    if len(p) < 2: continue
    cpu.append(float(p[0].rstrip("%")))
    n = re.match(r"([\d.]+)(\w+)", p[1])
    mem.append(float(n[1]) * {"B": 1/2**20, "KiB": 1/1024, "MiB": 1, "GiB": 1024}[n[2]])
busy = [c for c in cpu if c > 1] or cpu
fails = m.get("http_req_failed", {}).get("value", 0)
checks = m.get("checks", {})
bad_checks = checks.get("fails", 0)
print(f"{label:<22} {m['http_reqs']['rate']:>8.0f} req/s  p50 {d['med']:>7.1f} ms  p95 {d['p(95)']:>7.1f} ms  p99 {d['p(99)']:>7.1f} ms  "
      f"cpu avg {sum(busy)/len(busy):>5.0f}% max {max(cpu):>4.0f}%  mem max {max(mem):>6.1f} MiB  failed {fails*100:.2f}%  "
      f"checks failed {bad_checks}/{checks.get('passes', 0) + bad_checks}")
if fails or bad_checks:
    sys.exit(f"{label}: the workload did not get the answers it expects, so these numbers are not a measure of the service")
PY
