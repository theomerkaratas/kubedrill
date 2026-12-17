# Drill: Create an Ingress with TLS (1/5)

In Namespace `drins21` create an Ingress `pay` for host `pay.example.org` (all paths) to Service `pay` port 80, with TLS from Secret `pay-tls`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins21 create ingress pay --rule="pay.example.org/*=pay:80,tls=pay-tls"
```

Try the next repetition without looking at the solution.

</details>
