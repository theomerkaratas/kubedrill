# Drill: A NodePort Service with a fixed port (1/5)

In Namespace `drses21` create a NodePort Service `shop` for port 80, reachable on node port `31101`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses21 create service nodeport shop --tcp=80:80 --node-port=31101
```

Try the next repetition without looking at the solution.

</details>
