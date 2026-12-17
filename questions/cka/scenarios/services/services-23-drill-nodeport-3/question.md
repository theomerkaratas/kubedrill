# Drill: A NodePort Service with a fixed port (3/5)

In Namespace `drses23` create a NodePort Service `docs` for port 80, reachable on node port `31103`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses23 create service nodeport docs --tcp=80:80 --node-port=31103
```

Try the next repetition without looking at the solution.

</details>
