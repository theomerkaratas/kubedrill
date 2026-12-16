# Delete a Pod with curl

Namespace `api08` has Pods `keep` and `remove-me`. Using curl, delete `remove-me`. `keep` must survive.

A token for this scenario is waiting in `/course/api08/token`. Start with:

```bash
TOKEN=$(cat /course/api08/token)
```

<details>
<summary>Hint 1</summary>

`-X DELETE`

</details>

<details>
<summary>Hint 2</summary>

The URL must end in `/pods/remove-me`.

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api08/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" -X DELETE $API/api/v1/namespaces/api08/pods/remove-me
for i in $(seq 30); do kubectl -n api08 get pod remove-me >/dev/null 2>&1 || break; sleep 2; done
```

The response is the Pod with a `deletionTimestamp`: deletion has started, and finishes when the kubelet has stopped it.

</details>
