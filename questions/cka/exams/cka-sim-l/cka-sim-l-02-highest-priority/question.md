# The highest priority in the cluster

Inspect the **user-defined** PriorityClasses of the cluster (the ones whose name does not start with `system-`) and write the highest value among them into `/course/sim-l/2/highest.txt`. Only the number.

<details>
<summary>Hint</summary>

`kubectl get priorityclass --sort-by=.value`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get priorityclass --no-headers -o custom-columns=N:.metadata.name,V:.value | grep -v '^system-' | awk '{print $2}' | sort -n | tail -1 > /course/sim-l/2/highest.txt
```

</details>
