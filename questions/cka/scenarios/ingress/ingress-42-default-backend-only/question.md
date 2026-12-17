# Catch everything

Create Ingress `catchall` in `ingress-42` with no rules at all: every request goes to Service `fallback` port `80`. Only the object is checked.

<details>
<summary>Hint</summary>

`kubectl create ingress --default-backend=svc:port`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-42 create ingress catchall --default-backend=fallback:80
```

</details>
