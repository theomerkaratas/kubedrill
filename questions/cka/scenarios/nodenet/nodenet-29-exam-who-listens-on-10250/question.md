# Who listens on 10250

A firewall audit asks what listens on TCP port `10250` on the control plane. Write the **name of the process** to `/course/nodenet-29/process`.

<details>
<summary>Hint</summary>

`ss -ltnp`

</details>

<details>
<summary>Show solution</summary>

```bash
ss -ltnpH 'sport = :10250' | grep -oP 'users:\(\("\K[^"]+' | head -1 > /course/nodenet-29/process
```

</details>
