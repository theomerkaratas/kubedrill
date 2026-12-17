# Is the kubelet enabled?

Write whether the kubelet on the control plane is **enabled** at boot (the one word systemd prints) to `/course/nodes/40/enabled.txt`.

<details>
<summary>Hint</summary>

`systemctl is-enabled`

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl is-enabled kubelet > /course/nodes/40/enabled.txt || true
```

</details>
