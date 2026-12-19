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
