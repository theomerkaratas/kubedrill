# Read the exit code

Pod `migrate` in Namespace `mo05` has failed. Write the **exit code** of its container into `/course/mo05/code.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n mo05 describe pod migrate` shows it.

</details>

<details>
<summary>Hint 2</summary>

Or directly: `-o jsonpath='{.status.containerStatuses[0].state.terminated.exitCode}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo05 get pod migrate -o jsonpath='{.status.containerStatuses[0].state.terminated.exitCode}' > /course/mo05/code.txt
```

This app exits with its own code, 42. Application-specific codes are a hint to read the logs next.

</details>
