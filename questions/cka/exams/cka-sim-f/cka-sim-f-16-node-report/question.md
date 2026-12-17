# A report about the nodes

Write one line per node into `/course/sim-f/16/nodes`, sorted by node name, in the form:

```
<node name> <kubelet version>
```

Exactly one space between the two values, no header.

<details>
<summary>Hint</summary>

`kubectl get nodes -o jsonpath='{range .items[*]}...{end}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get nodes -o jsonpath='{range .items[*]}{.metadata.name} {.status.nodeInfo.kubeletVersion}{"\n"}{end}' | sort > /course/sim-f/16/nodes
```

</details>
