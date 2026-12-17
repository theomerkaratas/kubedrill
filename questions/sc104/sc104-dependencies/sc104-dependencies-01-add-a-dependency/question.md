# Add a local chart as a dependency

There are two charts in `/course/sc104/dependencies/1`: `hello` and `cache`.

Make `cache` (version `0.1.0`) a dependency of `hello`, referenced by its relative path, and vendor it so that `hello` renders both charts.

<details>
<summary>Hint</summary>

`helm dependency update <chart>`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/dependencies/1/hello
cat >> Chart.yaml <<'EOF'
dependencies:
  - name: cache
    version: 0.1.0
    repository: file://../cache
EOF
helm dependency update .
```

</details>
