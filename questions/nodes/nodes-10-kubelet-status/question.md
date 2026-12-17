# Is the kubelet running?

You are on the control plane. Save the last `50` lines of the **kubelet logs** to `/course/nd10/kubelet.log`.

<details>
<summary>Hint 1</summary>

`journalctl -u kubelet -n 50`

</details>

<details>
<summary>Show solution</summary>

```bash
journalctl -u kubelet -n 50 --no-pager > /course/nd10/kubelet.log
```

When a node is NotReady, this log usually names the reason in its last few lines.

</details>
