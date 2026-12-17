# Drill: A NodePort Service with a fixed port (2/5)

In Namespace `drses22` create a NodePort Service `blog` for port 80, reachable on node port `31102`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses22 create service nodeport blog --tcp=80:80 --node-port=31102
```

Try the next repetition without looking at the solution.

</details>
