# Two releases of one chart

Install the chart at `/course/helm-97/chart` twice into Namespace `hx-multi`:

- Release `blue` with `message=blue` and 1 replica
- Release `green` with `message=green` and 2 replicas

<details>
<summary>Hint</summary>

The release name is part of every resource name in this chart.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install blue /course/helm-97/chart -n hx-multi --set message=blue
helm install green /course/helm-97/chart -n hx-multi --set message=green,replicas=2
```

</details>
