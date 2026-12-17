# What does the node have?

Find the **capacity** of node `cka-worker` and save:

- the CPU capacity to `/course/sim-k/7/cpu.txt`
- the memory capacity to `/course/sim-k/7/memory.txt`

Each file holds one line in the format `<resource-name>: <value>`, for example `pods: 110`.

<details>
<summary>Hint</summary>

`kubectl describe node`, section `Capacity`. Not `Allocatable`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='cpu: {.status.capacity.cpu}{"\n"}' > /course/sim-k/7/cpu.txt
kubectl get node cka-worker -o jsonpath='memory: {.status.capacity.memory}{"\n"}' > /course/sim-k/7/memory.txt
```

</details>
