# KubeDrill

Hands-on practice for the Kubernetes certifications, running on your own machine. Every scenario has a task, a real cluster with a web terminal, and an automatic check of your answer.

Currently: **CKA** scenarios and twelve exam simulators (17 tasks each, on one screen), **CKAD** scenarios for the five domains of the curriculum, **SC104** (Developing Helm Charts) scenarios, **LFCS** (Linux system administration) scenarios that you solve as root on the lab node, and multiple-choice practice questions for **KCNA**, **PCA**, **CNPA**, **KCSA**, **TF004** (Terraform Associate 004) and **LFCA**, with a timed KCSA exam simulator. CKS is planned.

## Use it

You only need Docker, on macOS or Linux:

```bash
git clone https://github.com/theomerkaratas/kubedrill.git
cd kubedrill
docker compose up -d
```

Open http://localhost:8080. The first start downloads about 1 GB. Stop it with `docker compose stop`.

There is also a start script that waits until the lab is ready, in the [cka-prep](https://github.com/theomerkaratas/cka-prep/tree/main/lab) repository, or behind the **Get the Lab** button on the [study guide](https://theomerkaratas.github.io/cka-prep/).

> The `env` container runs privileged, because it runs a Kubernetes cluster inside Docker, and the lab terminal is a root shell on a node in it. Treat the lab as a local tool: keep it on `127.0.0.1` and don't expose it to people you don't trust.
>
> What it does limit: `env` sits on its own network with only the web frontend, so it can't reach the database, the accounts service or the checker. Anything running in the lab can reach public addresses (scenarios install packages and charts), but not private or link-local ones, so not your LAN, the other services or cloud metadata, and it can't call the env API. The rules are in [firewall.sh](backend/env/firewall.sh); the container doesn't start if they can't be set.

## Develop it

```bash
docker compose -f docker-compose.dev.yml up -d --build
```

Open http://localhost:8081. `questions/` is mounted, so question changes show up without a rebuild.

| Directory | What it is |
|---|---|
| `frontend/` | The web app, served by nginx |
| `backend/env/` | Owns the cluster (kind in Docker-in-Docker), prepares questions, serves the terminal |
| `backend/checker/` | Runs a question's `check.sh`. The same image runs `clusters.py`, which reports the CPU and RAM of the lab cluster for the **Sessions** list (the only service with the host's Docker socket) |
| `backend/auth/` | Sign up, sign in and sessions, stored in PostgreSQL |
| `questions/` | All scenarios, as `<exam>/<category>/<id>/` (CKA: `cka/scenarios/...` and `cka/exams/...`). Scripts shared between them are in `_shared/`. `manifest.json` says which lab the pack fits |
| `backend/questions/` | The image the questions are published in, and the script that copies them into the volume the other services read |
| `backend/tools/` | `lint_questions.py`, which checks a pack before release |

About half a minute after you leave a scenario, its lab cluster is deleted and a fresh one is created and paused, so the next scenario starts in seconds. While an exam is unfinished, or when a tab just stops responding, the cluster is only stopped and started again later. Tests for that and for the top bar:

```bash
python3 -m unittest discover -s backend/env/tests
node --test frontend/test/*.test.mjs
```

## Add a scenario

1. Create `questions/<exam>/<category>/<category>-<number>-<slug>/` (for CKA: `questions/cka/scenarios/<category>/...`) with:
   - `intro.md`: what the scenario covers, shown before the task
   - `question.md`: the task, hints and solution
   - `setup.sh`: prepares the cluster. It must work when run again on a used cluster
   - `check.sh`: prints `PASS: ...` or `FAIL: ...` lines (helpers are in `backend/lib.sh`). A line `WHY: ...` right after a `FAIL:` explains what was found, and `KIND: constraint` marks a "do not touch" rule: the result shows them as "rule broken" and counts the other checks as the partial score. `eq`, `like`, `gone` and `frozen` in `_shared/` print these lines for you
2. Add it to `questions/index.json`, with `exam` set to `cka`, `ckad`, `cks`, `kcsa`, `pca`, `sc104`, `cnpa`, `kcna`, `tf004`, `lfcs` or `lfca`. CKA scenarios also have a `difficulty` of `easy`, `medium` or `hard`, which the list can be filtered by.

Ids must be unique across exams, so prefix the category for the other exams, for example `questions/ckad/ckad-probes/ckad-probes-01-liveness/`. A new category appears in the menu by itself.

## Release

The lab and the questions are released separately. Neither image set contains the other: the questions are their own image, `kubedrill-questions`, which copies them into a volume when the lab starts. The frontend, env and checker mount that volume read-only at `/questions`.

**Questions only** (a new scenario, a fixed check): bump `contentVersion` in `questions/manifest.json` in the same PR. CI refuses a change under `questions/` that doesn't, and runs `python3 backend/tools/lint_questions.py`. When the PR is merged, GitHub Actions publishes `kubedrill-questions:<contentVersion>`. To ship it, raise the default `LAB_CONTENT` in `docker-compose.yml` and `install/docker-compose.yml`; `update.sh` downloads that file and pulls the new pack.

**The lab** (backend, frontend, helpers): change `VERSION` and the default `LAB_VERSION` in the same two compose files. When the PR is merged, GitHub Actions publishes `kubedrill-frontend`, `kubedrill-env`, `kubedrill-checker` and `kubedrill-auth` for amd64 and arm64.

**What ties them together** is `questions/manifest.json`:

| Field | Meaning |
|---|---|
| `contentVersion` | The version of the pack |
| `format` | The contract between the questions and the lab (`lib.sh`, the helpers in `_shared/`, the tools on the node image). The lab names the formats it runs in `backend/content.py`. Raise it, in both, when a change could break questions that are already written |
| `requires.lab` | The oldest lab that can run the pack |
| `requires.nodeImages` | The node images its scenarios were written for. Must include the one in `backend/env/Dockerfile` |

When the pack doesn't fit, env doesn't start the cluster. It reports why, and `start.sh` shows the message. Question ids are never changed: results are saved under them in the browser.

Scripts in a pack run as root in the lab, so a pack is only ever taken from the project's own registry, by tag set in the compose file.
