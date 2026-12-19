# Contributing

Thanks for helping. Open an issue first for anything bigger than a fix or a new scenario. By
contributing you agree that your work is released under the [MIT License](LICENSE). Report security
problems privately, as described in [SECURITY.md](SECURITY.md).

## Run the dev stack

You need Docker (on macOS or Linux), Go (the version in `backend/go.mod`), Python 3 and Node.

```bash
docker compose -f docker-compose.dev.yml up -d --build
```

Open http://localhost:8081. `questions/` is mounted, so question changes show up without a rebuild.
The layout of the repository is in the [README](README.md#develop-it). If you test on a real stack,
use a throwaway project (`docker compose -p <name> ...`, or `backend/tools/lab_stack.sh`) and remove
it afterwards, so you do not disturb a lab you use.

## Add a scenario

1. Create `questions/<exam>/<category>/<category>-<number>-<slug>/` (for CKA:
   `questions/cka/scenarios/<category>/...`) with:
   - `intro.md`: what the scenario covers, shown before the task
   - `question.md`: the task, hints and solution
   - `setup.sh`: prepares the cluster. It must work when run again on a used cluster
   - `check.sh`: prints `PASS: ...` or `FAIL: ...` lines (helpers are in `backend/lib.sh`). A line
     `WHY: ...` right after a `FAIL:` explains what was found, and `KIND: constraint` marks a "do not
     touch" rule: the result shows them as "rule broken" and counts the other checks as the partial
     score. `eq`, `like`, `gone` and `frozen` in `_shared/` print these lines for you
2. Add it to `questions/index.json`, with `exam` set to `cka`, `ckad`, `cks`, `kcsa`, `pca`, `sc104`,
   `cnpa`, `kcna`, `tf004`, `lfcs` or `lfca`. CKA scenarios also have a `difficulty` of `easy`,
   `medium` or `hard`.

Ids must be unique across exams, so prefix the category for the other exams, for example
`questions/ckad/ckad-probes/ckad-probes-01-liveness/`. Question ids are never changed afterwards:
results are saved under them in the browser. Scripts run as root in the lab.

## Keep a setup parallel safe

When a learner leaves a scenario, the lab keeps the cluster and removes only what the scenario created, in the
background, if every setup that ran on the cluster is "parallel safe" (`backend/internal/env/parallel.go` and
`footprint.go`). Otherwise the cluster is deleted and made again, which takes much longer. A setup that is not safe
is not wrong, it is just slower to leave; a setup that is classified safe and leaves something behind is a bug,
because the next scenario starts on top of it. To stay safe, a `setup.sh`:

- uses only `source /questions/_shared/exam.sh` (or `learn.sh`), `fresh_ns NAME`, `fresh_dir /course/...`,
  `put /course/...` and `kubectl ...`, one command per line, with no `&&`, `;`, pipes, `$(...)` or backticks;
- puts everything in namespaces it made itself with `fresh_ns`, and names the namespace in every command (`-n`, or
  `namespace:` in every object of a manifest). Nothing may land in `default`;
- writes files only under `/course` (`put`, `fresh_dir`), which are recorded and removed;
- does not touch nodes (labels, taints, cordon, `on "$WORKER" ...`), `kube-system`, CRDs, webhooks, APIServices, the
  default StorageClass, or objects that belong to no namespace (PersistentVolumes, StorageClasses, ClusterRoles,
  PriorityClasses, ...). `helm` is not safe either.

If a setup must do one of these, leave it as it is: it is classified unsafe and the cluster is replaced when it is
left. If it creates a cluster-scoped object and you want it cleaned, label it with `kd_own <kind> <name>` (see
`backend/lib.sh`) and make sure the kind is one of those `RemoveLeftovers` knows (`leftovers.go`); then run the
audit below.

### Audit the classification

The audit runs the setup of scenarios that are classified safe on a real cluster, leaves them the way a learner
does, and compares the cluster with a snapshot taken before (namespaces, every cluster-scoped kind including nodes
with their taints, CRDs, webhooks and StorageClasses, what is in `kube-system` and the other namespaces the cluster
starts with, the static pod manifests, Helm releases, `/course`). It lists every scenario that leaves a difference,
and every safe scenario whose cluster was replaced or whose cleanup failed. It is not part of CI: a scenario takes
about 15 seconds (so `--sample 30` is a matter of minutes, and all of them about three hours). Stopping it
with Ctrl-C still writes the report for what was audited. It needs Docker, Go and Python 3, builds a throwaway lab from your checkout in its
own compose project, and removes it at the end.

```bash
bash backend/tools/audit_parallel_safe.sh --sample 20            # 20 random safe scenarios
bash backend/tools/audit_parallel_safe.sh --only pods-01-run     # one or more, by id
bash backend/tools/audit_parallel_safe.sh --exam ckad --sample 0 # every safe CKAD scenario
```

The report is `audit-report.md`, the results `audit-results.json` (use `--report` and `--results` to move them).
`--seed` makes a sample repeatable and `--budget-minutes` stops a long run. To fix what it finds, prefer making
the setup unsafe (or the classifier stricter) over weakening the audit. Run the audit whenever you change the
classifier, `lib.sh`'s recording or `RemoveLeftovers`; the tests of the audit's own snapshot and diff are
`backend/env/tests/test_audit_parallel_safe.py`, and `go test -tags audit ./internal/env/` (with
`KUBEDRILL_AUDIT_OUT=file`) writes the classifier's answer for every scenario.

## Bump `contentVersion`

Any change under `questions/` must also raise `contentVersion` in `questions/manifest.json`, in the
same PR. CI refuses the PR otherwise, because the questions image is only published when the
manifest changes. Do not touch `VERSION` or the `LAB_VERSION` / `LAB_CONTENT` defaults in the compose
files; the maintainer does that when releasing (see [Release](README.md#release)).

## Python mirrors

`backend/content.py` and `backend/paths.py` mirror `internal/content` and `internal/paths`. If you
change a rule in one, change the other and say so in the PR. Python is for development tooling only.

## Checks

Run these before you open a PR; CI runs the same ones.

```bash
cd backend && go vet ./... && go test ./...      # set TEST_DATABASE_URL=postgres://... to run the auth tests against PostgreSQL
cd backend && python3 -m unittest env/tests/test_*.py
python3 backend/tools/lint_questions.py
node --test frontend/test/*.test.mjs
(cd frontend && npm run build)
for f in docker-compose.yml docker-compose.dev.yml install/docker-compose.yml; do
  POSTGRES_PASSWORD=x docker compose -f "$f" config -q
done
```

When you add a Go package under `backend/internal`, add it to the `COPY` lines of every Dockerfile
under `backend/*/` that imports it. Keep the network layout and the egress rules in
`backend/env/firewall.sh`, and keep the `env` service unprivileged.
