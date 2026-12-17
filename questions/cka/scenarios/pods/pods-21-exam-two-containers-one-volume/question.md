# Two containers, one volume

Create Pod `clock` in Namespace `ox-pair` with two `busybox:1.36` containers sharing an emptyDir at `/shared`: `writer` runs `sh -c 'while true; do date >> /shared/time; sleep 2; done'` and `reader` runs `sh -c 'touch /shared/time; tail -f /shared/time'`.

<details>
<summary>Hint</summary>

One volume, two `volumeMounts`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: clock, namespace: ox-pair}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: s, emptyDir: {}}]
  containers:
    - {name: writer, image: "busybox:1.36", command: [sh, -c, "while true; do date >> /shared/time; sleep 2; done"], volumeMounts: [{name: s, mountPath: /shared}]}
    - {name: reader, image: "busybox:1.36", command: [sh, -c, "touch /shared/time; tail -f /shared/time"], volumeMounts: [{name: s, mountPath: /shared}]}
EOF
```

</details>
