# Filter with a label selector

Namespace `api04` has several Pods. Using curl, list **only the Pods with label `tier=db`** and save the response to `/course/api04/db.json`.

A token for this scenario is waiting in `/course/api04/token`. Start with:

```bash
TOKEN=$(cat /course/api04/token)
```

<details>
<summary>Hint 1</summary>

The query parameter is called `labelSelector`.

</details>

<details>
<summary>Hint 2</summary>

`curl -G ... --data-urlencode 'labelSelector=tier=db'`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api04/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s -G --cacert $CA -H "Authorization: Bearer $TOKEN" --data-urlencode 'labelSelector=tier=db' $API/api/v1/namespaces/api04/pods > /course/api04/db.json
```

Filtering happens on the server. The other Pods were never sent to you.

</details>
