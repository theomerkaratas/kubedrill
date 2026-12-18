"""Environment backend: owns the lab cluster, runs question setups, serves the terminal."""
import asyncio
import fcntl
import json
import os
import pty
import signal
import struct
import subprocess
import termios
import time

from aiohttp import WSMsgType, web

import content
from lifecycle import DELETED, Lifecycle, describe, explain_timeout, read_index, setup_progress
from parallel import parallel_safe
from usage import summarize
from paths import question_file

CLUSTER = "cka"
CONTROLPLANE = "cka-control-plane"
NODE_IMAGE = os.environ["NODE_IMAGE"]
SETUP_TIMEOUT = 600
PARALLEL_SETUPS = 4
# Every terminal is a `docker exec bash` in the control plane, so there is a ceiling.
MAX_TERMINALS = 8
open_terminals = 0
# Lists the containers that were running when the cluster was stopped for being idle.
# It lives in the Docker volume, so it survives a restart of this service.
STOPPED_MARKER = "/var/lib/docker/kubedrill-stopped"
# Present after the cluster was deleted because its scenario was left.
DELETED_MARKER = "/var/lib/docker/kubedrill-deleted"
# Lists the containers of a fresh cluster that is waiting, paused, for the next scenario.
WARM_MARKER = "/var/lib/docker/kubedrill-warm"
# Shared with the checker, which holds it while a check.sh runs.
CHECK_LOCK = "/run/dind/kubedrill-check.lock"


async def run(*cmd, timeout=600, on_line=None):
    proc = await asyncio.create_subprocess_exec(
        *cmd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT, start_new_session=True, limit=2**20)

    async def read():
        if not on_line:
            return (await proc.communicate())[0]
        lines = []
        async for line in proc.stdout:
            lines.append(line)
            on_line(line.decode(errors="replace").strip())
        await proc.wait()
        return b"".join(lines)

    try:
        out = await asyncio.wait_for(read(), timeout)
    except asyncio.TimeoutError:
        try:
            os.killpg(proc.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass  # it exited just as the time ran out
        await proc.wait()
        return 124, f"timed out after {timeout}s"
    return proc.returncode, out.decode(errors="replace")


async def stop_cluster():
    code, out = await run("docker", "ps", "--format", "{{.Names}}", timeout=30)
    if code:
        raise RuntimeError(out[-500:])
    names = out.split()
    if not names:
        return
    with open(STOPPED_MARKER, "w") as f:
        f.write("\n".join(names))
    code, out = await run("docker", "stop", "-t", "30", *names, timeout=180)
    if code:
        raise RuntimeError(out[-500:])


async def delete_cluster():
    code, out = await run("kind", "delete", "cluster", "--name", CLUSTER, timeout=180)
    if code:
        raise RuntimeError(out[-500:])
    for marker in (STOPPED_MARKER, WARM_MARKER):
        if os.path.exists(marker):
            os.remove(marker)
    open(DELETED_MARKER, "w").close()


async def create_spare():
    await create_cluster(state="warming")
    # Let it settle completely, so nothing is left half started when it is paused.
    life.step("Waiting for the nodes and system pods")
    for what in (["nodes", "--all"], ["pods", "--all", "-n", "kube-system"]):
        code, out = await kubectl("wait", "--for=condition=Ready", *what, "--timeout=180s", timeout=200)
        if code:
            raise RuntimeError(out[-500:])
    os.remove(DELETED_MARKER)


async def pause_spare():
    code, out = await run("docker", "ps", "--format", "{{.Names}}", "--filter",
                          f"label=io.x-k8s.kind.cluster={CLUSTER}", timeout=30)
    names = out.split()
    if code or not names:
        raise RuntimeError(out[-500:] or "no containers to pause")
    with open(WARM_MARKER, "w") as f:
        f.write("\n".join(names))
    code, out = await run("docker", "pause", *names, timeout=60)
    if code:
        await run("docker", "unpause", *names, timeout=60)
        os.remove(WARM_MARKER)
        raise RuntimeError(out[-500:])


async def resume_spare():
    with open(WARM_MARKER) as f:
        names = f.read().split()
    life.step("Waking up the fresh environment")
    for name in sorted(names, key=lambda n: n != CONTROLPLANE):
        code, out = await run("docker", "unpause", name, timeout=60)
        if code:
            # Not paused any more, for example after Docker itself was restarted.
            code, out = await run("docker", "start", name, timeout=120)
        if code:
            raise RuntimeError(f"could not wake {name}: {out[-500:]}")
    if not await wait_for_api(80):
        raise RuntimeError("The waiting environment did not wake up. Use Reset cluster to get a new one.")
    code, out = await kubectl("wait", "--for=condition=Ready", "nodes", "--all", "--timeout=120s", timeout=140)
    if code:
        raise RuntimeError(out[-500:])
    os.remove(WARM_MARKER)


async def kubectl(*args, timeout):
    return await run("docker", "exec", CONTROLPLANE, "kubectl",
                     "--kubeconfig=/etc/kubernetes/admin.conf", *args, timeout=timeout)


async def start_cluster():
    """Start what stop_cluster stopped, or create a new cluster after delete_cluster."""
    if os.path.exists(DELETED_MARKER):
        await create_cluster()
        os.remove(DELETED_MARKER)
        return
    if os.path.exists(WARM_MARKER):
        return await resume_spare()
    try:
        with open(STOPPED_MARKER) as f:
            names = f.read().split()
    except FileNotFoundError:
        names = [CONTROLPLANE]
    # The control plane first, so the nodes get their addresses back in the same order.
    for name in sorted(names, key=lambda n: n != CONTROLPLANE):
        life.step(f"Starting node {name}")
        code, out = await run("docker", "start", name, timeout=120)
        if code:
            raise RuntimeError(f"could not start {name}: {out[-500:]}")
    if await wait_for_api(80):
            await install_helm()
            if os.path.exists(STOPPED_MARKER):
                os.remove(STOPPED_MARKER)
            return
    raise RuntimeError("The cluster was started, but its API server did not become ready. "
                       "Nothing was deleted. Restart the env service to try again, or use Reset cluster.")


async def wait_for_api(attempts):
    life.step("Waiting for the Kubernetes API server")
    started = reported = time.monotonic()
    for _ in range(attempts):
        if await cluster_healthy():
            life.step(f"API server is ready (took {time.monotonic() - started:.0f}s)")
            return True
        now = time.monotonic()
        if now - reported >= 15:
            reported = now
            life.step(f"API server is not answering yet ({now - started:.0f}s)")
        await asyncio.sleep(3)
    life.step(f"API server did not answer after {time.monotonic() - started:.0f}s")
    return False


def check_guard():
    fd = os.open(CHECK_LOCK, os.O_RDWR | os.O_CREAT, 0o666)
    try:
        fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        os.close(fd)
        return None
    return lambda: os.close(fd)


life = Lifecycle(stop_cluster=stop_cluster, start_cluster=start_cluster, delete_cluster=delete_cluster,
                 create_spare=create_spare, pause_spare=pause_spare,
                 check_guard=check_guard,
                 log=lambda line: print(line, flush=True))
set_state = life.set_state


async def create_cluster(state="starting"):
    set_state(state, "Creating the cluster (the first run downloads ~1 GB)")
    life.step("Deleting the old cluster, if there is one")
    await run("kind", "delete", "cluster", "--name", CLUSTER)

    def progress(line):
        # kind reports each step when it begins, " • Preparing nodes 📦 ...", and when it ends, " ✓ Preparing nodes 📦"
        if line.startswith(("•", "✓", "✗")):
            life.step(line)

    code, out = await run("kind", "create", "cluster", "--name", CLUSTER,
                          "--image", NODE_IMAGE, "--config", "/lab/kind.yaml",
                          "--wait", "180s", timeout=900, on_line=progress)
    if code:
        raise RuntimeError(out[-2000:])
    set_state(state, "Installing terminal tools")
    code, out = await install_tools()
    if code:
        print(f"warning: could not install terminal tools:\n{out}", flush=True)
    await install_helm()


async def install_tools():
    script = r"""
cat >> /root/.bashrc <<'EOF'
export KUBECONFIG=/etc/kubernetes/admin.conf
alias k=kubectl
source <(kubectl completion bash)
complete -o default -F __start_kubectl k
EOF
apt-get update -qq && apt-get install -y -qq vim bash-completion less >/dev/null &&
echo 'source /usr/share/bash-completion/bash_completion' | cat - /root/.bashrc > /tmp/rc && mv /tmp/rc /root/.bashrc
"""
    return await run("docker", "exec", CONTROLPLANE, "bash", "-c", script, timeout=240)


async def install_helm():
    code, out = await run("docker", "cp", "/lab/bin/helm", f"{CONTROLPLANE}:/usr/local/bin/helm")
    if code:
        raise RuntimeError(f"could not install helm on the control plane: {out}")


async def cluster_healthy():
    code, _ = await run("docker", "exec", CONTROLPLANE, "kubectl",
                        "--kubeconfig=/etc/kubernetes/admin.conf", "get", "--raw=/readyz",
                        timeout=15)
    return code == 0


async def stop_returned_nodes():
    """Docker starts the nodes again when it restarts itself. Stop them if the cluster is meant to be off.

    Leaves the markers alone (they say how to bring the cluster back), and paused nodes paused."""
    code, out = await run("docker", "ps", "--format", "{{.Names}}", "--filter", "status=running",
                          "--filter", f"label=io.x-k8s.kind.cluster={CLUSTER}", timeout=30)
    if code:
        raise RuntimeError(out[-500:])
    names = out.split()
    if not names:
        return
    life.step(f"Docker started the cluster again by itself, stopping {', '.join(names)}")
    code, out = await run("docker", "stop", "-t", "30", *names, timeout=180)
    if code:
        raise RuntimeError(out[-500:])


def verify_content():
    """Refuse questions that this lab can't run. Raises content.ContentError."""
    manifest = content.verify("/questions", content.lab_version(), NODE_IMAGE)
    life.step(f"Questions {manifest['contentVersion']} (format {manifest['format']})")


async def boot():
    async with life.lock:
        try:
            verify_content()
            for _ in range(60):
                if (await run("docker", "info", timeout=10))[0] == 0:
                    break
                await asyncio.sleep(1)
            else:
                raise RuntimeError("Docker did not start. Is the container privileged?")

            away = [detail for marker, detail in (
                (DELETED_MARKER, DELETED),
                (WARM_MARKER, "A fresh environment is waiting for your next scenario."),
                (STOPPED_MARKER, "Stopped to save CPU and memory. It starts again with your next scenario."),
            ) if os.path.exists(marker)]
            if away:
                if not life.in_use():
                    await stop_returned_nodes()
                set_state("stopped", away[0])
                if life.in_use():
                    life.spawn(life.wake())
                return

            _, clusters = await run("kind", "get", "clusters")
            if CLUSTER in clusters.split():
                set_state("starting", "Waiting for the existing cluster")
                await run("sh", "-c", f"docker start $(docker ps -aq --filter label=io.x-k8s.kind.cluster={CLUSTER})")
                if await wait_for_api(40):
                    await install_helm()
                    set_state("ready")
                    return
            await create_cluster()
            set_state("ready")
        except Exception as exc:
            set_state("error", str(exc))


async def get_status(_):
    return web.json_response(life.status())


async def get_usage(_):
    """What the lab's containers use. Read-only: asks the nested Docker, never the host's."""
    code, out = await run("docker", "stats", "--no-stream", "--no-trunc", "--format", "{{json .}}", timeout=30)
    used = summarize(out) if code == 0 else None
    if used is None:
        return web.json_response({"error": "No usage to report"}, status=503)
    return web.json_response(used, headers={"Cache-Control": "no-store"})


async def lease(request):
    life.acquire(request.match_info["id"])
    return web.json_response(life.status())


async def release(request):
    life.release(request.match_info["id"], discard=request.query.get("discard") == "1",
                 now=request.query.get("now") == "1")
    return web.json_response({"ok": True})


async def prepare(request):
    qid = request.match_info["id"]
    script = question_file(qid, "setup.sh")
    if not script:
        return web.json_response({"ok": False, "output": "This question has no setup.sh"}, status=404)
    async def work():
        started = time.monotonic()
        life.step("Resetting what earlier scenarios changed on the nodes")
        code, out = await run("bash", "-c", "source /lab/lib.sh; reset_nodes", timeout=SETUP_TIMEOUT)
        if code != 124:
            life.step("Running the setup script")
            reset_out = out
            code, out = await run(
                "bash", "-c", 'source /lab/lib.sh; set -eo pipefail; source "$1"', "setup", script,
                timeout=max(1, SETUP_TIMEOUT - (time.monotonic() - started)),
                on_line=show_progress())
            out = reset_out + out
        took = f"{time.monotonic() - started:.0f}s"
        if code == 124:
            life.step(f"Setup timed out after {took}, checking the control plane")
        elif code:
            life.step(f"Setup failed after {took} (exit code {code})")
        else:
            life.step(f"Setup finished in {took}")
        if code == 124:
            _, pods = await run("docker", "exec", CONTROLPLANE, "kubectl", "--kubeconfig=/etc/kubernetes/admin.conf",
                                "--request-timeout=20s", "-n", "kube-system", "get", "pods", "-o", "json", timeout=40)
            out = f"{out}\n\n{explain_timeout(pods)}"
        return code, out

    result = await life.prepare(qid, describe(qid, read_index("/questions/index.json")), work)
    if result is None:
        return web.json_response({"ok": False, "output": "The environment is busy or not ready"}, status=409)
    code, out = result
    if code:
        print(f"setup of {qid} failed (exit {code}):\n{out[-2000:]}", flush=True)
    return web.json_response({"ok": code == 0, "output": out[-10000:]})


async def prepare_parallel(request):
    """Set up, a few at a time, those of the given questions whose setups don't get in each
    other's way. Answers with the ids that are done; the page prepares the rest one by one."""
    try:
        ids = list(dict.fromkeys((await request.json())["ids"]))
    except (ValueError, KeyError, TypeError):
        return web.json_response({"ok": False, "output": "Expected {\"ids\": [...]}"}, status=400)
    scripts = {}
    for qid in ids:
        path = question_file(qid, "setup.sh") if isinstance(qid, str) else None
        if path:
            with open(path) as f:
                if parallel_safe(f.read()):
                    scripts[qid] = path
    if len(scripts) < 2:
        return web.json_response({"ok": True, "done": []})

    async def work():
        life.step("Resetting what earlier scenarios changed on the nodes")
        await run("bash", "-c", "source /lab/lib.sh; reset_nodes", timeout=SETUP_TIMEOUT)
        slots = asyncio.Semaphore(PARALLEL_SETUPS)
        index = read_index("/questions/index.json")

        async def one(qid, script):
            info = describe(qid, index) or {}
            exam = info.get("exam")
            name = f"Question {exam['number']}" if exam else info.get("title") or qid
            async with slots:
                started = time.monotonic()
                code, out = await run("bash", "-c", 'source /lab/lib.sh; set -eo pipefail; source "$1"',
                                      "setup", script, timeout=SETUP_TIMEOUT)
                took = f"{time.monotonic() - started:.0f}s"
            if code:
                life.step(f"{name} did not finish after {took}, it will be tried again on its own")
                print(f"setup of {qid} failed (exit {code}):\n{out[-2000:]}", flush=True)
                return None
            life.step(f"{name} is ready ({took})")
            return qid

        done = await asyncio.gather(*(one(q, s) for q, s in scripts.items()))
        return [qid for qid in done if qid]

    key = "parallel:" + ",".join(sorted(scripts))
    done = await life.prepare(key, {"title": f"{len(scripts)} questions at once"}, work)
    if done is None:
        return web.json_response({"ok": False, "output": "The environment is busy or not ready"}, status=409)
    return web.json_response({"ok": True, "done": done})


def show_progress():
    last = None

    def on_line(line):
        nonlocal last
        text = setup_progress(line)
        if text and text != last:
            last = text
            life.step(text)
    return on_line


async def events(request):
    """The status as server-sent events: once on connect, then on every change."""
    response = web.StreamResponse(headers={
        "Content-Type": "text/event-stream", "Cache-Control": "no-store",
        "X-Accel-Buffering": "no",  # tells nginx to pass each event on at once
    })
    await response.prepare(request)
    try:
        async for status in life.updates():
            message = ": keep-alive\n\n" if status is None else f"data: {json.dumps(status)}\n\n"
            await response.write(message.encode())
    except ConnectionError:
        pass  # the panel was closed
    return response


async def reset(_):
    if life.lock.locked():
        return web.json_response({"ok": False, "output": "The environment is busy"}, status=409)

    async def job():
        async with life.lock:
            try:
                await create_cluster()
                for marker in (STOPPED_MARKER, DELETED_MARKER, WARM_MARKER):
                    if os.path.exists(marker):
                        os.remove(marker)
                life.touch()
                set_state("ready")
            except Exception as exc:
                set_state("error", str(exc))

    set_state("starting", "Resetting the cluster")
    life.spawn(job())
    return web.json_response({"ok": True}, status=202)


def set_size(fd, cols, rows):
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, 0, 0))


async def terminal(request):
    ws = web.WebSocketResponse(heartbeat=30)
    await ws.prepare(request)
    if life.state != "ready":  # not while a setup is still changing the cluster
        await ws.close()
        return ws
    global open_terminals
    if open_terminals >= MAX_TERMINALS:
        await ws.close(code=1013, message=b"Too many terminals are open")
        return ws

    master, slave = pty.openpty()
    set_size(master, 80, 24)
    proc = subprocess.Popen(
        ["docker", "exec", "-it", "-e", "TERM=xterm-256color", "-w", "/root", CONTROLPLANE, "bash"],
        stdin=slave, stdout=slave, stderr=slave, start_new_session=True,
        preexec_fn=lambda: fcntl.ioctl(0, termios.TIOCSCTTY, 0))
    os.close(slave)

    loop = asyncio.get_running_loop()
    queue = asyncio.Queue()

    def readable():
        try:
            data = os.read(master, 65536)
        except OSError:
            data = b""
        if not data:
            loop.remove_reader(master)
        queue.put_nowait(data)

    loop.add_reader(master, readable)

    async def pump():
        while data := await queue.get():
            await ws.send_bytes(data)
        await ws.close()

    pump_task = asyncio.create_task(pump())
    open_terminals += 1  # no await since the check above, so the count can't be raced
    try:
        async for msg in ws:
            if msg.type == WSMsgType.BINARY:
                life.touch()
                data = msg.data
                while data:
                    data = data[os.write(master, data):]
            elif msg.type == WSMsgType.TEXT:
                try:
                    m = json.loads(msg.data)
                    if m.get("type") == "resize":
                        set_size(master, int(m["cols"]), int(m["rows"]))
                except (ValueError, KeyError, struct.error):
                    pass
    finally:
        loop.remove_reader(master)
        pump_task.cancel()
        if proc.poll() is None:
            proc.kill()
        await loop.run_in_executor(None, proc.wait)
        os.close(master)
        open_terminals -= 1
    return ws


async def on_startup(app):
    app["boot"] = asyncio.create_task(boot())
    app["watch"] = asyncio.create_task(life.watch())


app = web.Application()
app.on_startup.append(on_startup)
app.add_routes([
    web.get("/api/env/status", get_status),
    web.get("/api/env/events", events),
    web.get("/api/env/usage", get_usage),
    web.post("/api/env/prepare/{id}", prepare),
    web.post("/api/env/prepare-parallel", prepare_parallel),
    web.post("/api/env/reset", reset),
    web.post("/api/env/lease/{id}", lease),
    web.post("/api/env/release/{id}", release),
    web.get("/ws/terminal", terminal),
])
web.run_app(app, port=8000, print=None)
