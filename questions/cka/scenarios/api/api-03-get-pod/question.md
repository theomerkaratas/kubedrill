# Get one Pod

Fetch **only** Pod `alpha` of Namespace `api03` with curl and save the response to `/course/api03/alpha.json`.

A token for this scenario is waiting in `/course/api03/token`. Start with:

```bash
TOKEN=$(cat /course/api03/token)
```

<details>
<summary>Hint 1</summary>

Take the path for listing Pods and add one more segment.

</details>

<details>
<summary>Hint 2</summary>

`/api/v1/namespaces/api03/pods/alpha`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api03/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" $API/api/v1/namespaces/api03/pods/alpha > /course/api03/alpha.json
```

This is `kubectl get pod alpha -o json`.

</details>
