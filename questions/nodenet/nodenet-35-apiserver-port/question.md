# What listens on 6443?

Write the name of the process that listens on TCP port `6443` on the control plane to `/course/nodenet/35/proc.txt`.

<details>
<summary>Hint</summary>

`ss -ltnp`

</details>

<details>
<summary>Show solution</summary>

```bash
ss -ltnp | grep ':6443 ' | grep -o 'kube-apiserver' | head -1 > /course/nodenet/35/proc.txt
```

</details>
