# Drill: Create an Ingress with TLS (3/5)

In Namespace `drins23` create an Ingress `admin` for host `admin.example.org` (all paths) to Service `admin` port 80, with TLS from Secret `admin-tls`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins23 create ingress admin --rule="admin.example.org/*=admin:80,tls=admin-tls"
```

Try the next repetition without looking at the solution.

</details>
