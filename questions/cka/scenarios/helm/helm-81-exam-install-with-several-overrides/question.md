# Install with several overrides

Install the chart at `/course/helm-81/chart` as Release `checkout` in Namespace `hx-payments`, with `replicas` set to `2` and `message` set to `payments-live`.

<details>
<summary>Hint</summary>

`helm install --help`, look for `--set`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install checkout /course/helm-81/chart -n hx-payments --set replicas=2,message=payments-live
```

</details>
