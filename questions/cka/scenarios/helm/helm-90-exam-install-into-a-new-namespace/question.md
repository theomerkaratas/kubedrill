# Install into a new Namespace

Namespace `hx-fresh` does not exist. With a single Helm command, create it and install the chart at `/course/helm-90/chart` into it as Release `landing`, waiting until all resources are ready.

<details>
<summary>Hint</summary>

Two flags: one creates the Namespace, one waits.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install landing /course/helm-90/chart -n hx-fresh --create-namespace --wait --timeout 180s
```

</details>
