# Drill: A NodePort Service with a fixed port (4/5)

In Namespace `drses24` create a NodePort Service `wiki` for port 80, reachable on node port `31104`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses24 create service nodeport wiki --tcp=80:80 --node-port=31104
```

Try the next repetition without looking at the solution.

</details>
