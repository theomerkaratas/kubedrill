# DaemonSet update strategy

DaemonSet `collector` in Namespace `wx-agents` should only replace a Pod when an administrator deletes it. Change its update strategy accordingly, then set its image to `busybox:1.37`. The running Pod must **not** be replaced by you.

<details>
<summary>Hint</summary>

There are two update strategies for DaemonSets.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-agents patch ds collector --type=merge -p '{"spec":{"updateStrategy":{"type":"OnDelete","rollingUpdate":null}}}'
kubectl -n wx-agents set image ds collector main=busybox:1.37
```

</details>
