# High priority, polite

Create PriorityClass `scheduling-42-polite` with value `55000` which puts Pods ahead in the queue but **never evicts** other Pods.

<details>
<summary>Hint</summary>

`preemptionPolicy`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass scheduling-42-polite --value=55000 --preemption-policy=Never
```

</details>
