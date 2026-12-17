# Send /api somewhere else

HTTPRoute `shopfront-route` in Namespace `i-shopfront` sends all traffic to Service `pages-svc`. Extend it so that requests with the path prefix `/api` go to Service `orders-svc` on port `8080`, while all other traffic keeps going to `pages-svc`.

No Gateway controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

Add a second entry to `spec.rules` with `matches[].path.type: PathPrefix`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-shopfront patch httproutes.gateway.networking.k8s.io shopfront-route --type=json -p '[{"op":"add","path":"/spec/rules/-","value":{"matches":[{"path":{"type":"PathPrefix","value":"/api"}}],"backendRefs":[{"name":"orders-svc","port":8080}]}}]'
```

</details>
