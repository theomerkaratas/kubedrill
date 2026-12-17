# Resource usage scripts

metrics-server is installed in the cluster. Write two bash scripts which use `kubectl`:

1. `/course/sim-c/7/node.sh` should show the resource usage of nodes, sorted by memory
2. `/course/sim-c/7/pod.sh` should show the resource usage of Pods and their containers, in Namespace `kube-system`

Right after preparing, it can take a minute until metrics are available.

<details>
<summary>Hint</summary>

`kubectl top --help`

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'kubectl top node --sort-by=memory' > /course/sim-c/7/node.sh
echo 'kubectl top pod -n kube-system --containers' > /course/sim-c/7/pod.sh
```

</details>
