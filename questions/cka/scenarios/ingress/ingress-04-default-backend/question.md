# Where does everything else go?

Create an Ingress `catchall` in Namespace `ig04` without any host rules, whose **default backend** is Service `fallback` port `80`.

<details>
<summary>Hint 1</summary>

`kubectl create ingress --help` mentions `--default-backend`.

</details>

<details>
<summary>Hint 2</summary>

`--default-backend=fallback:80`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig04 create ingress catchall --default-backend=fallback:80
```

This is where a friendly 404 page usually lives.

</details>
