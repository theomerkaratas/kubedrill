# Drill: Create an Ingress with TLS (4/5)

In Namespace `drins24` create an Ingress `portal` for host `portal.example.org` (all paths) to Service `portal` port 80, with TLS from Secret `portal-tls`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins24 create ingress portal --rule="portal.example.org/*=portal:80,tls=portal-tls"
```

Try the next repetition without looking at the solution.

</details>
