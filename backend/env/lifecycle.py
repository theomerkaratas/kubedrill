"""When the lab cluster runs, stops and starts again, and what it is busy with.

Browser tabs that have a scenario or an exam open hold a lease and renew it while they
are open. Once no lease is left, nothing is running and nobody has used the environment
for a while, the cluster is put away. If the last tab left a scenario on purpose, the
cluster is replaced by a fresh spare, which waits paused (no CPU) for the next lease.
Otherwise (an exam that isn't
finished, a tab that stopped answering) it is only stopped, and the next lease starts it
again.

Nothing here talks to Docker or HTTP directly: the server passes that in, so the rules
can be tested without a cluster.
"""
import asyncio
import collections
import json
import re
import time

# A lease that isn't renewed expires. Browsers throttle timers in background tabs to
# about once a minute, so this has to be well above that.
LEASE_TTL = 180
# How long to wait after the last tab left. Covers a reload and going from one scenario
# to the next through the menu.
RELEASE_GRACE = 30
DELETED = "Deleted. A fresh environment is created with your next scenario."
# How many steps the status keeps for the badge's popover.
LOG_SIZE = 300

# The lines of a setup's output that are shown while it runs. Only what says "still
# waiting for Kubernetes": the rest names what the setup creates or breaks, which would
# give the task away.
SETUP_PROGRESS = re.compile(r"^(Waiting for .+|.+ successfully rolled out|.+ condition met)$")


def setup_progress(line):
    line = line.strip()
    return line if SETUP_PROGRESS.match(line) else None


def state_step(value, detail, job):
    """The log line for entering a state."""
    if value == "ready":
        return "Ready"
    if value == "preparing":
        job = job or {}
        exam = job.get("exam")
        if exam:
            return f"Preparing {exam['name']}, question {exam['number']} of {exam['total']}: {job['title']}"
        return f"Preparing {job.get('title') or detail}"
    if value == "error":
        return f"Error: {detail}"
    return detail or value


def describe(qid, index):
    """What a question id refers to, for people. None if the index doesn't know it."""
    question = next((q for q in index if q.get("id") == qid), None)
    if not question:
        return None
    category = category_of(qid)
    label, _, name = question.get("title", "").partition(": ")
    info = {"track": str(question.get("exam", "")).upper(), "category": label,
            "title": name or label, "exam": None}
    if category and category.startswith("cka-sim-"):
        ids = [q["id"] for q in index if category_of(q.get("id", "")) == category]
        info["exam"] = {"name": label, "number": ids.index(qid) + 1, "total": len(ids)}
    return info


def explain_timeout(pods_json):
    """A likely reason for a setup that timed out, from `kubectl get pods -n kube-system -o json`."""
    try:
        pods = json.loads(pods_json)["items"]
    except (ValueError, KeyError, TypeError):
        return "The Kubernetes API did not answer, so the cluster itself is probably unhealthy or starved for CPU."
    broken = []
    for pod in pods:
        component = pod.get("metadata", {}).get("labels", {}).get("component", "")
        if component not in ("etcd", "kube-apiserver", "kube-controller-manager", "kube-scheduler"):
            continue
        statuses = pod.get("status", {}).get("containerStatuses") or [{}]
        if not all(s.get("ready") for s in statuses):
            broken.append(f"{component} ({sum(s.get('restartCount', 0) for s in statuses)} restarts)")
    if not broken:
        return "The control plane looks healthy, so the setup script itself took too long."
    return ("The cluster's control plane is not healthy: " + ", ".join(sorted(broken)) + " not ready. "
            "Setups cannot finish like this. The usual cause is Docker running out of CPU or memory: "
            "stop other clusters or containers and try again, or use Reset cluster.")


def category_of(qid):
    parts = qid.split("-")
    for i in range(1, len(parts)):
        if parts[i].isdigit():
            return "-".join(parts[:i])
    return None


class Lifecycle:
    def __init__(self, *, stop_cluster, start_cluster, delete_cluster, create_spare, pause_spare, check_guard,
                 clock=time.monotonic, ttl=LEASE_TTL, grace=RELEASE_GRACE, log=print):
        self.stop_cluster = stop_cluster    # async () -> None
        self.delete_cluster = delete_cluster  # async () -> None
        self.create_spare = create_spare    # async () -> None, leaves a fresh cluster running
        self.pause_spare = pause_spare      # async () -> None
        self.start_cluster = start_cluster  # async () -> None, raises if it can't
        self.check_guard = check_guard      # () -> release function, or None while a check runs
        self.clock, self.ttl, self.grace, self.log = clock, ttl, grace, log
        self.state, self.detail = "starting", "Starting Docker"
        self.job = None
        self.steps = collections.deque(maxlen=LOG_SIZE)
        self.since = clock()
        self.lock = asyncio.Lock()
        self.leases = {}
        # Until the first tab shows up, give the page a full TTL to load.
        self.stop_after = clock() + ttl
        self.tasks = set()
        # The last tab left a scenario on purpose, so its environment is to be deleted.
        self.discard = False
        self.setup = None  # (question id, task) while a setup runs
        self.changed = asyncio.Event()  # replaced on every change; wakes the log streams

    def set_state(self, value, detail="", job=None):
        changed = (value, detail) != (self.state, self.detail)
        if changed:
            self.since = self.clock()
        self.state, self.detail, self.job = value, detail, job
        self.log(f"[{value}] {detail}")
        if changed or not self.steps:
            self.record(state_step(value, detail, job))
        else:
            self.notify()

    def record(self, text):
        self.steps.append({"at": int(time.time() * 1000), "text": text[:500]})
        self.notify()

    def notify(self):
        event, self.changed = self.changed, asyncio.Event()
        event.set()

    async def updates(self, heartbeat=15):
        """Yields the status now and after every change, and None when nothing happened for a while."""
        while True:
            event = self.changed  # taken first, so a change during the yield isn't missed
            yield self.status()
            while not event.is_set():
                try:
                    await asyncio.wait_for(event.wait(), heartbeat)
                except asyncio.TimeoutError:
                    yield None

    def step(self, text):
        """Something worth showing about the work in progress."""
        self.log(f"[{self.state}] {text}")
        self.record(text)

    def status(self):
        return {"state": self.state, "detail": self.detail, "job": self.job,
                "elapsed": int(self.clock() - self.since), "log": list(self.steps)}

    def spawn(self, coro):
        task = asyncio.ensure_future(coro)
        self.tasks.add(task)
        task.add_done_callback(self.tasks.discard)
        return task

    def touch(self, seconds=None):
        self.stop_after = max(self.stop_after, self.clock() + (self.grace if seconds is None else seconds))

    def acquire(self, lease):
        self.leases[lease] = self.clock() + self.ttl
        self.discard = False
        if self.state == "stopped" and not self.lock.locked():
            self.set_state("starting", "Starting the cluster")
            self.spawn(self.wake())

    def release(self, lease, discard=False, now=False):
        if self.leases.pop(lease, None) is not None and not self.leases:
            self.discard = discard
            # A closing page may only be reloading, so it gets a grace period to come back.
            # A page that navigated away from its scenario says so with `now`.
            immediately = discard and now
            self.stop_after = self.clock() + (0 if immediately else self.grace)
            if immediately:
                self.spawn(self.tick())

    def in_use(self):
        now = self.clock()
        expired = [k for k, until in self.leases.items() if until <= now]
        for k in expired:
            del self.leases[k]
        return bool(self.leases)

    async def wake(self):
        async with self.lock:
            self.set_state("starting", "Starting the cluster")
            try:
                await self.start_cluster()
            except Exception as exc:
                self.set_state("error", str(exc))
            else:
                self.touch()
                self.set_state("ready")

    async def tick(self):
        """Stop or delete the cluster if it is idle. Returns True if it did."""
        idle_states = ("ready", "stopped", "error") if self.discard else ("ready",)
        if self.state not in idle_states or self.lock.locked() or self.in_use() or self.clock() < self.stop_after:
            return False
        release_guard = self.check_guard()
        if release_guard is None:  # an answer is being checked right now
            self.touch()
            return False
        delete = self.discard
        self.discard = False
        try:
            async with self.lock:
                if delete:
                    self.set_state("stopping", "Deleting the environment of the scenario you left")
                else:
                    self.set_state("stopping", "No scenario or exam is open")
                try:
                    await (self.delete_cluster() if delete else self.stop_cluster())
                except Exception as exc:
                    verb = "delete" if delete else "stop"
                    self.set_state("error", f"Could not {verb} the cluster: {exc}")
                    return False
                if delete:
                    await self.warm()
                else:
                    self.set_state("stopped", "Stopped to save CPU and memory. It starts again with your next scenario.")
        finally:
            release_guard()
        if self.state == "stopped" and self.in_use():  # somebody opened a scenario in the meantime
            self.spawn(self.wake())
        return True

    async def warm(self):
        """Replace the cluster that was just deleted. Called with the lock held."""
        self.set_state("warming", "Creating a fresh environment for your next scenario")
        try:
            await self.create_spare()
        except Exception as exc:
            self.step(f"Could not create it ahead of time: {exc}")
            self.set_state("stopped", DELETED)
            return
        if self.in_use():  # somebody is already waiting for it
            self.touch()
            self.set_state("ready")
            return
        try:
            await self.pause_spare()
        except Exception as exc:
            # It works, it just isn't paused. The normal idle stop will pick it up.
            self.step(f"Could not pause the fresh environment: {exc}")
            self.touch()
            self.set_state("ready")
            return
        self.set_state("stopped", "A fresh environment is waiting for your next scenario.")

    async def prepare(self, qid, info, work):
        """Run work() as the setup of qid. None if the environment can't take it now.

        The work is shielded: a browser that disconnects doesn't interrupt a setup halfway,
        and one that comes back while it runs waits for that run instead of starting another.
        """
        if self.setup and self.setup[0] == qid:
            return await asyncio.shield(self.setup[1])
        if self.state == "stopped" and not self.lock.locked():
            self.set_state("starting", "Starting the cluster")
            self.spawn(self.wake())
            return None
        if self.lock.locked() or self.state != "ready":
            return None

        async def job():
            async with self.lock:
                self.set_state("preparing", qid, {"id": qid, **(info or {})})
                try:
                    return await work()
                finally:
                    self.setup = None
                    self.touch()
                    self.set_state("ready")

        task = self.spawn(job())
        self.setup = (qid, task)
        await asyncio.sleep(0)  # let it take the lock before another request looks
        return await asyncio.shield(task)

    async def watch(self, interval=5):
        while True:
            await asyncio.sleep(interval)
            await self.tick()


def read_index(path):
    try:
        with open(path) as f:
            return json.load(f)
    except (OSError, ValueError):
        return []
