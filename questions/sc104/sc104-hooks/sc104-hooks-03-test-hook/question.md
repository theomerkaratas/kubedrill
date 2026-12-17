# Add a helm test to a chart

Add a test to the chart in `/course/sc104/hooks/3/hello`: a Pod called `<release name>-smoke`, image `busybox:1.36`, which runs `true`.

Install the chart as release `web` in Namespace `sc104-hooks-3` and run its tests.

<details>
<summary>Hint</summary>

The Pod needs `restartPolicy: Never`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/hooks/3/hello
mkdir templates/tests
cat > templates/tests/smoke.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: {{ .Release.Name }}-smoke
  annotations:
    helm.sh/hook: test
spec:
  restartPolicy: Never
  containers:
    - name: smoke
      image: busybox:1.36
      command: ["true"]
EOF
helm install web . -n sc104-hooks-3
helm test web -n sc104-hooks-3
```

</details>
