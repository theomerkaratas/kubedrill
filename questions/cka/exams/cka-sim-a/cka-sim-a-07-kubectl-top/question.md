# Resource usage scripts

metrics-server is installed in the cluster. Write two bash scripts which use `kubectl`:

1. `/course/sim-a/7/node.sh` should show the resource usage of nodes
2. `/course/sim-a/7/pod.sh` should show the resource usage of Pods and their containers, in all Namespaces

Right after preparing, it can take a minute until metrics are available.

<details>
<summary>Hint</summary>

`kubectl top --help`

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'kubectl top node ' > /course/sim-a/7/node.sh
echo 'kubectl top pod -A --containers' > /course/sim-a/7/pod.sh
```

</details>
