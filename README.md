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

> The `env` container runs privileged, because it runs a Kubernetes cluster inside Docker.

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
| `questions/` | All scenarios, as `<exam>/<category>/<id>/` (CKA: `cka/scenarios/...` and `cka/exams/...`). Scripts shared between them are in `_shared/` |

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

Change the version in `VERSION` and the default `LAB_VERSION` in `docker-compose.yml` and `install/docker-compose.yml` in your PR. When the PR is merged to `main`, GitHub Actions publishes `kubedrill-frontend`, `kubedrill-env`, `kubedrill-checker` and `kubedrill-auth` to GHCR for amd64 and arm64. Also bump the default `LAB_VERSION` in `install/docker-compose.yml`, which the installer downloads.
