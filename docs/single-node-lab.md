# Single-node lab (`LAB_NODES=1`): report

Opt-in mode: one schedulable control plane, no worker. The full lab (two nodes) stays the default.

## 1. Which scenarios need the worker

`python3 backend/tools/needs_worker.py` greps `question.md`, `setup.sh` and `check.sh` of every hands-on scenario.

| | count |
|---|---|
| hands-on scenarios (setup.sh + check.sh) | 1713 |
| quiz questions (no cluster) | 712 |
| **need the worker** | **125** (7.3%) |
| **work unchanged on one node** | **1588 (92.7%)**, 94.8% of all 2425 entries |

Why the 125 need it (the signals overlap; 125 is their union plus the 10 named by hand):

| signal | scenarios |
|---|---|
| `$WORKER` / `cka-worker` (`on "$WORKER"`, node-level breakage, node names in the task) | 73 |
| `kubeadm join/token`, `new_node`, `start_machine` (a machine joins the cluster) | 37 |
| `kubectl taint` on a node | 13 |
| `cordon`, `uncordon`, `drain` | 11 |
| named by hand (`EXTRA` in the tool): one Pod per node, anti-affinity, spread, tolerating a control-plane taint | 10 |

The share is far above the 70% bar, so it was implemented. The regexes over-select a little on purpose (a scenario that merely
mentions `cordon` in its text is marked) and they cannot see a scenario that needs two nodes without saying so, e.g. an
anti-affinity task with a replica count above one. The 10 in `EXTRA` were found by reading the 36 scenarios that mention
affinity, spread, DaemonSets or node counts. Whether the others (`workloads-05-daemonset` and friends) pass on one node is
**not verified**: the nightly run (`nightly_scenarios.sh`) with `LAB_NODES=1` is the check, and a scenario it finds broken is
added to `EXTRA`.

## 2. Detection rule

An optional field on the entry in `questions/index.json`:

```json
{"exam": "cka", "id": "workloads-12-drain", "title": "...", "needs": ["worker"]}
```

* **Format 1 stays.** Nothing reads index.json strictly: `paths.Question` (Go) and the page ignore unknown keys and
  `lint_questions.py` only checks the keys it knows. A lab of format 1 that doesn't know `needs` just runs the scenario, as before, on its
  two nodes. So there is no bump of `format` and no `requires.lab` change.
* The field is written by `needs_worker.py --write` and **checked by `lint_questions.py`** (and `test_needs_worker.py`): a scenario whose
  scripts start using `$WORKER` without being marked fails the pack's lint, so the mark can't drift.
* Known gap: a single-node lab with content from before this field marks nothing, and those scenarios fail in their setup instead of
  saying "needs the full lab". The pack and the lab are released together, so this only matters for a manual `LAB_CONTENT` downgrade.
* A format bump would only be needed if a later change made `needs` mandatory.

## 3. Idle cost, 1 vs 2 nodes

Measured on this Mac (Docker Desktop VM: 8 CPUs, 7.75 GiB): `kind create cluster` with `kindest/node:v1.35.0` (the pack's node
image) and the config of each mode, all pods Ready, 90 s of settling, then `docker stats --no-stream` three times, 20 s apart. Nothing else
was started by the test; the machine's own kubedrill stack stayed running next to it.

| | control plane | worker | total RAM | CPU (3 samples, % of one core) |
|---|---|---|---|---|
| 1 node | 713 / 715 / 716 MiB | n/a | **~715 MiB** | 12.1, 4.0, 8.1 (avg 8.1) |
| 2 nodes | 726 / 737 / 740 MiB | 116 MiB | **~855 MiB** | 13.1, 5.6, 18.5 (avg 12.4) |

* RAM: **about 140 MB less (16%)**. The worker itself is only ~116 MiB; the control plane is the same size in both.
* CPU: roughly 4 points of one core less on average; the samples are noisy (4–18%), treat it as "somewhat lower".
* Without a worker kind removes the `node-role.kubernetes.io/control-plane` taint, so workloads schedule on the control plane (checked:
  the single node has `taints: <none>`, the two-node control plane has `NoSchedule`).

Limits of the measurement: three samples per mode, run once, and on the host's Docker rather than inside the lab's Docker-in-Docker,
so the lab's own overhead (dockerd, the env service, ~40 MiB) is not included in either column. The saving is the same in both.
It is not a big lever: if memory is the problem, the 715 MiB control plane remains.

## 4. What is in the change

* `backend/env/kind-single.yaml`, chosen by `Config.Nodes` (`ParseNodes(LAB_NODES)`, only `1`, `2` or empty); `LAB_NODES` is passed to the
  env service by both compose files. The nodes count is stored in the Docker volume: changing `LAB_NODES` replaces the cluster on the
  next start (a cluster from before the marker counts as two nodes).
* `lib.sh`: with `LAB_NODES=1` `$WORKER` is empty, `reset_nodes` skips it and `on ""` fails with a clear message.
* `POST /api/env/prepare/{id}` answers 422 `{"needsFullLab": true}` without running anything; `prepare-parallel` leaves such scenarios out.
* `GET /api/env/status` carries `nodes`; the status popover shows it and the scenario list marks "needs the full lab" (dimmed, still opens, and
  the task page says why instead of a failed setup).
* Exam simulators are not filtered: a simulator task that needs the worker reports "setup failed" in a single-node lab.
