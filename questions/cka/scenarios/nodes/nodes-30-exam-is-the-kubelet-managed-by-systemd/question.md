# Is the kubelet managed by systemd

On the control plane, write whether the `kubelet` service is **enabled at boot** (the one-word answer of systemctl) to `/course/nodes-30/enabled` and whether it is **currently active** to `/course/nodes-30/active`.

<details>
<summary>Hint</summary>

`systemctl is-enabled` and `systemctl is-active`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl is-enabled kubelet > /course/nodes-30/enabled || true
systemctl is-active kubelet > /course/nodes-30/active || true
```

</details>
