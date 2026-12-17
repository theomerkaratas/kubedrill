# Eviction order

Look at all Pods in Namespace `project-atlas` and find the ones that would probably be terminated **first** if the node ran out of CPU or memory.

Write their names into `/course/sim-a/4/pods.txt`, one per line.

<details>
<summary>Hint</summary>

Every Pod has a QoS class in `.status.qosClass`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-atlas get pod -o jsonpath='{range .items[?(@.status.qosClass=="BestEffort")]}{.metadata.name}{"\n"}{end}' > /course/sim-a/4/pods.txt
```

</details>
