# Drill: Read a flag from the etcd manifest (4/5)

Find the value of etcd's `--peer-cert-file` flag and write only the value into `/course/dretd24/answer.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -oP -- '- --peer-cert-file=\K.*' /etc/kubernetes/manifests/etcd.yaml > /course/dretd24/answer.txt
```

Try the next repetition without looking at the solution.

</details>
