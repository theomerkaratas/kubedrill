# Fix a chart that does not render

The chart in `/course/sc104/testing/1/hello` does not render. Fix it. The Deployment must still take its replica count from `replicas`.

<details>
<summary>Hint</summary>

Run `helm template web <chart> --debug` and read the file name and line number.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/testing/1/hello
sed -i 's/{{ .Values.replicas }$/{{ .Values.replicas }}/' templates/deployment.yaml
helm lint .
```

</details>
