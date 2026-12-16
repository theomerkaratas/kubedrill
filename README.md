# KubeDrill

Hands-on practice for the Kubernetes certifications, running on your own machine. Every scenario has a task, a real cluster with a web terminal, and an automatic check of your answer.

Currently: **140 CKA scenarios** (Helm, Kustomize, kubeadm, Network Policies, Volumes, etcd, Troubleshooting). CKAD and CKS are planned.

## Use it

You only need Docker, on macOS or Linux. The compose file and the start script live in the [cka-prep](https://github.com/theomerkaratas/cka-prep/tree/main/lab) repository, or use the **Get the Lab** button on the [study guide](https://theomerkaratas.github.io/cka-prep/).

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
| `backend/checker/` | Runs a question's `check.sh` |
| `questions/` | All scenarios |

## Add a scenario

1. Create `questions/<category>/<category>-<number>-<slug>/` with:
   - `question.md`: the task, hints and solution
   - `setup.sh`: prepares the cluster. It must work when run again on a used cluster
   - `check.sh`: prints `PASS: ...` or `FAIL: ...` lines (helpers are in `backend/lib.sh`)
2. Add it to `questions/index.json`, with `exam` set to `cka`, `ckad` or `cks`.

Ids must be unique across exams, so prefix the category for the other exams, for example `questions/ckad-probes/ckad-probes-01-liveness/`. A new category appears in the menu by itself.

## Release

```bash
git tag v0.2.0
```

```bash
git push origin v0.2.0
```

GitHub Actions publishes `kubedrill-frontend`, `kubedrill-env` and `kubedrill-checker` to GHCR for amd64 and arm64. Then bump the default version in `lab/docker-compose.yml` in cka-prep.
