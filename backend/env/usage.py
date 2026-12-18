"""CPU and memory of the lab's own containers, from `docker stats --no-stream` of the nested Docker."""
import json
import re

UNITS = {"B": 1, "KiB": 1024, "MiB": 1024**2, "GiB": 1024**3, "TiB": 1024**4}


def memory_bytes(usage):
    """Bytes in the "used" half of "657.5MiB / 7.75GiB"."""
    match = re.match(r"\s*([\d.]+)\s*([KMGT]?i?B)", usage or "")
    return int(float(match[1]) * UNITS.get(match[2], 1)) if match else 0


def summarize(stats):
    """{"cpu": cores, "memory": bytes} summed over the containers (one JSON object per line),
    or None if none is running."""
    cpu, memory, seen = 0.0, 0, 0
    for line in stats.splitlines():
        try:
            row = json.loads(line)
            cpu += float(str(row["CPUPerc"]).rstrip("%") or 0)
            memory += memory_bytes(row["MemUsage"])
        except (ValueError, KeyError, TypeError):
            continue
        seen += 1
    return {"cpu": round(cpu / 100, 1), "memory": memory} if seen else None
