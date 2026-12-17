# Install a chart from a directory

A chart is in `/course/helm/101/chart`. Install it as release `demo` in Namespace `helm-101` with `replicas` set to `2`.

<details>
<summary>Hint</summary>

`helm install <name> <dir> -n <ns> --set key=value`

</details>

<details>
<summary>Show solution</summary>

```bash
helm install demo /course/helm/101/chart -n helm-101 --set replicas=2
```

</details>
