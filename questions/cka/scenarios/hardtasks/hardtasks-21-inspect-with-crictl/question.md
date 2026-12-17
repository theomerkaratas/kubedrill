# Investigate a container from the node

Pod `ledger-api` in Namespace `hard-runtime` runs on the control plane node, where your terminal is.

Using `crictl`:

1. Write the full ID of its container into `/course/hard/21/id`
2. Write the PID of its main process, as seen by the node, into `/course/hard/21/pid`
3. Write the container's logs into `/course/hard/21/log`

<details>
<summary>Hint</summary>

`crictl ps`, `crictl inspect` (look at `info.pid`) and `crictl logs`.

</details>

<details>
<summary>Show solution</summary>

```bash
id=$(crictl ps -q --no-trunc --state Running --label io.kubernetes.pod.name=ledger-api --label io.kubernetes.pod.namespace=hard-runtime)
echo "$id" > /course/hard/21/id
crictl inspect "$id" | jq .info.pid > /course/hard/21/pid
crictl logs "$id" > /course/hard/21/log 2>&1
```

</details>
