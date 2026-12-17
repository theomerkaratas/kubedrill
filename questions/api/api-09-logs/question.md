# Read logs with curl

Pod `worker` in Namespace `api09` printed something when it started. Using curl, save its logs to `/course/api09/worker.log`.

A token for this scenario is waiting in `/course/api09/token`. Start with:

```bash
TOKEN=$(cat /course/api09/token)
```

<details>
<summary>Hint 1</summary>

`log` is a subresource of the Pod.

</details>

<details>
<summary>Hint 2</summary>

`/api/v1/namespaces/api09/pods/worker/log`

</details>

<details>
<summary>Show solution</summary>

```bash
TOKEN=$(cat /course/api09/token)
API=https://127.0.0.1:6443
CA=/etc/kubernetes/pki/ca.crt
curl -s --cacert $CA -H "Authorization: Bearer $TOKEN" $API/api/v1/namespaces/api09/pods/worker/log > /course/api09/worker.log
```

Query parameters work here too: `?tailLines=10` is `--tail=10`, and `?previous=true` is `--previous`.

</details>
