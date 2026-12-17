# Drill: A NodePort Service with a fixed port (5/5)

In Namespace `drses25` create a NodePort Service `chat` for port 80, reachable on node port `31105`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses25 create service nodeport chat --tcp=80:80 --node-port=31105
```

Try the next repetition without looking at the solution.

</details>
