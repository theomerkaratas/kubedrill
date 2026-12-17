# An Ingress with the wrong backend

Deployment `tickets-app` in Namespace `i-tickets` should be reachable through Ingress `tickets-ing` for host `tickets.kubedrill.localhost`. It isn't. Find out what is wrong with the Ingress and fix it.

No ingress controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

Compare the backend of the Ingress with `kubectl -n i-tickets get svc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-tickets patch ingress tickets-ing --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service","value":{"name":"tickets-svc","port":{"number":3000}}}]'
```

</details>
