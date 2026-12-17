# Add a path to a live Ingress

Ingress `shop` in Namespace `ig11` sends `/` to Service `web`. Add a second path: prefix `/api` to Service `api` port `8080`. The existing route must stay.

<details>
<summary>Hint 1</summary>

`kubectl -n ig11 edit ingress shop` is perfectly fine here.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig11 patch ingress shop --type=json -p '[{"op":"add","path":"/spec/rules/0/http/paths/-","value":{"path":"/api","pathType":"Prefix","backend":{"service":{"name":"api","port":{"number":8080}}}}}]'
```

For requests to `/api/...` both paths match, and the longer one wins.

</details>
