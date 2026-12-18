# Repair an Ingress backend

Ingress `site` in Namespace `ckad-ingress-fix` should send all requests for `site.example.com` to Service `web` on port 80, but it does not work. Fix the **Ingress**. Do not change the Service.

<details>
<summary>Hint 1</summary>

`kubectl -n ckad-ingress-fix get svc` and `kubectl -n ckad-ingress-fix describe ingress site`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-ingress-fix patch ingress site --type=json -p '[
  {"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service/name","value":"web"},
  {"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service/port/number","value":80}]'
```

</details>
