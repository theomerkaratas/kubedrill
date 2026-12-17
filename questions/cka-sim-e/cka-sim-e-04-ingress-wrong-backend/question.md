# An Ingress that returns 503

Requests through Ingress `docs` in Namespace `e-docs` return `503`. Service `docs-web` and its Pods are healthy and must not be changed.

Fix the Ingress. (No ingress controller runs in this lab, so the object is checked.)

<details>
<summary>Hint</summary>

Compare the backend name and port in the Ingress with `kubectl get svc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-docs patch ingress docs --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service","value":{"name":"docs-web","port":{"number":8080}}}]'
```

</details>
