# Which port is the scheduler on?

Write the **TCP port** that `kube-scheduler` listens on into `/course/nn05/port.txt`.

<details>
<summary>Hint 1</summary>

`ss -lntp | grep scheduler`

</details>

<details>
<summary>Show solution</summary>

```bash
ss -lntp | grep scheduler
echo 10259 > /course/nn05/port.txt
```

10259 for the scheduler, 10257 for the controller manager, 10250 for the kubelet.

</details>
