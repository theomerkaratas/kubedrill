# An exact path

Create Ingress `health` in `ingress-37` which sends **exactly** `/healthz` (and nothing below it) to Service `probe` port `8081`. Only the object is checked.

<details>
<summary>Hint</summary>

Without a trailing `*`, `kubectl create ingress` writes pathType Exact.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-37 create ingress health --rule='/healthz=probe:8081'
```

</details>
