# Use one subchart twice

The chart `/course/sc104/dependencies/4/app` should contain the chart `/course/sc104/dependencies/4/cache` **twice**, under the aliases `sessions` and `pages`.

Declare both in `/course/sc104/dependencies/4/app/Chart.yaml` (repository `file://../cache`, version `0.1.0`) and vendor them with Helm, so that the chart renders a ConfigMap for each.

<details>
<summary>Hint</summary>

Two entries in `dependencies`, same `name`, different `alias`. Then `helm dependency update`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/sc104/dependencies/4/app/Chart.yaml <<'EOF'
dependencies:
  - name: cache
    version: 0.1.0
    repository: file://../cache
    alias: sessions
  - name: cache
    version: 0.1.0
    repository: file://../cache
    alias: pages
EOF
helm dependency update /course/sc104/dependencies/4/app
```

</details>
