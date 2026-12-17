# Make a chart pass helm lint

`helm lint /course/sc104/testing/5/hello` fails. There is more than one problem. Fix the chart until lint passes. The chart is called `hello` and this is its version `1.4.0`.

<details>
<summary>Hint</summary>

Look at every required field of `Chart.yaml`: `apiVersion`, `name`, `version`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/sc104/testing/5/hello/Chart.yaml <<'EOF'
apiVersion: v2
name: hello
description: A very small chart for learning Helm
version: 1.4.0
EOF
helm lint /course/sc104/testing/5/hello
```

</details>
