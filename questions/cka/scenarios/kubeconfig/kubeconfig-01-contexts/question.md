# Which contexts are there?

You work on the file `/course/kc01/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc01/config`.

Save the **names of all contexts** in it, one per line, to `/course/kc01/contexts.txt`.

<details>
<summary>Hint 1</summary>

`get-contexts -o name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc01/config config get-contexts -o name > /course/kc01/contexts.txt
```

This reads a file. No cluster is contacted.

</details>
