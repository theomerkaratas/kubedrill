# Curl the API as a ServiceAccount

ServiceAccount `caller` in `api-45` may list Pods. Use its token and `curl` against `https://cka-control-plane:6443` to list the Pods of `api-45`, and save the JSON response to `/course/api/45/pods.json`.

<details>
<summary>Hint</summary>

`kubectl create token`, `curl --cacert /etc/kubernetes/pki/ca.crt -H "Authorization: Bearer ..."`

</details>

<details>
<summary>Show solution</summary>

```bash
t=$(kubectl -n api-45 create token caller)
curl -sf --cacert /etc/kubernetes/pki/ca.crt -H "Authorization: Bearer $t" https://cka-control-plane:6443/api/v1/namespaces/api-45/pods > /course/api/45/pods.json
```

</details>
