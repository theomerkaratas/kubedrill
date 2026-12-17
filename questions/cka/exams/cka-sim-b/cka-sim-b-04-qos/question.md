# Eviction order

Look at all Pods in Namespace `project-nova` and find the ones that would probably be terminated **last** if the node ran out of CPU or memory.

Write their names into `/course/sim-b/4/pods.txt`, one per line.

<details>
<summary>Hint</summary>

Every Pod has a QoS class in `.status.qosClass`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-nova get pod -o jsonpath='{range .items[?(@.status.qosClass=="Guaranteed")]}{.metadata.name}{"\n"}{end}' > /course/sim-b/4/pods.txt
```

</details>
