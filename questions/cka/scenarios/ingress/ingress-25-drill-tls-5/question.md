# Drill: Create an Ingress with TLS (5/5)

In Namespace `drins25` create an Ingress `mail` for host `mail.example.org` (all paths) to Service `mail` port 80, with TLS from Secret `mail-tls`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins25 create ingress mail --rule="mail.example.org/*=mail:80,tls=mail-tls"
```

Try the next repetition without looking at the solution.

</details>
