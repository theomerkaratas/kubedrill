# Collect container logs

In Namespace `ckad-logs`:

1. Pod `runner` has two containers, `main` and `helper`. Write the logs of **`main`** only into `/course/ckad/logs/main.log`.
2. Pod `crasher` keeps crashing. Write the logs of its **previous** container instance into `/course/ckad/logs/crash.log`.

<details>
<summary>Hint 1</summary>

Pods with several containers need `-c`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-logs logs runner -c main > /course/ckad/logs/main.log
kubectl -n ckad-logs logs crasher --previous > /course/ckad/logs/crash.log
```

</details>
