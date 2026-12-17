# Drill: Create an Ingress with TLS (2/5)

In Namespace `drins22` create an Ingress `login` for host `login.example.org` (all paths) to Service `login` port 80, with TLS from Secret `login-tls`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins22 create ingress login --rule="login.example.org/*=login:80,tls=login-tls"
```

Try the next repetition without looking at the solution.

</details>
