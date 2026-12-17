# List Pods with curl

There are Pods in Namespace `api02`. List them **with curl** and save the response to `/course/api02/pods.json`.

A token for this scenario is waiting in `/course/api02/token`. Start with:

```bash
TOKEN=$(cat /course/api02/token)
```

<details>
<summary>Hint 1</summary>

The header is `-H "Authorization: Bearer $TOKEN"`.

</details>

<details>
<summary>Hint 2</summary>

The path is `/api/v1/namespaces/api02/pods`.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api02/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" $API/api/v1/namespaces/api02/pods > /course/api02/pods.json
```

The answer is a `PodList`, with the Pods under `items`. The table that kubectl prints is made from this.

</details>
