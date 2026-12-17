# Restart for memory, not for CPU

Create a Pod `app` in Namespace `au08` (image `busybox:1.36`, command `sleep 1d`) where a CPU resize needs **no restart** and a memory resize **restarts the container**.

<details>
<summary>Hint 1</summary>

`resizePolicy` is a field of the container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: au08}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      resizePolicy:
        - {resourceName: cpu, restartPolicy: NotRequired}
        - {resourceName: memory, restartPolicy: RestartContainer}
EOF
kubectl -n au08 wait --for=condition=Ready pod --all --timeout=180s
```

It cannot be added to a running Pod, so it has to be in the manifest from the start.

</details>
