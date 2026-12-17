# List Deployments with curl

Using curl, list the Deployments of Namespace `api11` and save the response to `/course/api11/deployments.json`.

A token for this scenario is in `/course/api11/token`. The API server is at `https://127.0.0.1:6443`, its CA at `/etc/kubernetes/pki/ca.crt`.

<details>
<summary>Hint 1</summary>

Deployments are in group `apps`, version `v1`.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api11/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" $API/apis/apps/v1/namespaces/api11/deployments > /course/api11/deployments.json
```

`kubectl api-resources` tells you the group of any resource.

</details>
