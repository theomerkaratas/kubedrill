# Is the node allowed to route?

Save the output of `sysctl net.ipv4.ip_forward` on the control plane to `/course/nn10/forward.txt`.

<details>
<summary>Hint 1</summary>

The command is in the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
sysctl net.ipv4.ip_forward > /course/nn10/forward.txt
```

It is one of the prerequisites of `kubeadm init`. To make it survive a reboot, it goes into a file in `/etc/sysctl.d/`.

</details>
