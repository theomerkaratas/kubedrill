# Resource usage scripts

metrics-server is installed in the cluster. Write two bash scripts which use `kubectl`:

1. `/course/sim-b/7/node.sh` should show the resource usage of nodes, sorted by CPU
2. `/course/sim-b/7/pod.sh` should show the resource usage of Pods in all Namespaces, sorted by memory

Right after preparing, it can take a minute until metrics are available.

<details>
<summary>Hint</summary>

`kubectl top --help`

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'kubectl top node --sort-by=cpu' > /course/sim-b/7/node.sh
echo 'kubectl top pod -A --sort-by=memory' > /course/sim-b/7/pod.sh
```

</details>
