# Scale a Deployment with curl

Deployment `web` in Namespace `api07` has 1 replica. Using curl, scale it to `3`.

A token for this scenario is waiting in `/course/api07/token`. Start with:

```bash
TOKEN=$(cat /course/api07/token)
```

<details>
<summary>Hint 1</summary>

Deployments are in group `apps`, so the path starts with `/apis/apps/v1`.

</details>

<details>
<summary>Hint 2</summary>

PATCH `.../deployments/web/scale` with `{"spec":{"replicas":3}}` as a merge patch.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api07/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/merge-patch+json" -X PATCH $API/apis/apps/v1/namespaces/api07/deployments/web/scale -d '{"spec":{"replicas":3}}'
```

This is exactly the request that `kubectl scale` sends.

</details>
