# Require a minimum Kubernetes version

The chart `/course/sc104/types/4/hello` must only be installable on Kubernetes **1.31 or newer**, including provider builds with a suffix like `1.31.2-gke.100`.

Declare that in the chart.

<details>
<summary>Hint</summary>

`kubeVersion: ">=1.31.0-0"`. Try it with `helm template web <chart> --kube-version 1.30.0`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'kubeVersion: ">=1.31.0-0"' >> /course/sc104/types/4/hello/Chart.yaml
```

</details>
