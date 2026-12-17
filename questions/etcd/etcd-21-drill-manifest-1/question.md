# Drill: Read a flag from the etcd manifest (1/5)

Find the value of etcd's `--data-dir` flag and write only the value into `/course/dretd21/answer.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -oP -- '- --data-dir=\K.*' /etc/kubernetes/manifests/etcd.yaml > /course/dretd21/answer.txt
```

Try the next repetition without looking at the solution.

</details>
