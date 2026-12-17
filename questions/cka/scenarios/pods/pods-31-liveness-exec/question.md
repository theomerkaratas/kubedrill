# A liveness command

Create Pod `watched` in `pods-31` (image `busybox:1.36`) running `touch /tmp/alive; sleep infinity`, with a liveness probe that checks every `10` seconds whether `/tmp/alive` exists.

<details>
<summary>Hint</summary>

`livenessProbe.exec.command` and `periodSeconds`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: watched, namespace: pods-31}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: c
      image: busybox:1.36
      command: [sh, -c, "touch /tmp/alive; sleep infinity"]
      livenessProbe:
        periodSeconds: 10
        exec: {command: [cat, /tmp/alive]}
YAML
```

</details>
