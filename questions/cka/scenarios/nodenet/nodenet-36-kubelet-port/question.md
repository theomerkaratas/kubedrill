# On which port does the kubelet serve?

Write the TCP port on which the kubelet serves its **authenticated** HTTPS API to `/course/nodenet/36/port.txt`.

<details>
<summary>Hint</summary>

`ss -ltnp | grep kubelet`, and ignore the one bound to 127.0.0.1.

</details>

<details>
<summary>Show solution</summary>

```bash
echo 10250 > /course/nodenet/36/port.txt
```

</details>
