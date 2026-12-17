# Move a Pod to a new priority

Create PriorityClass `f-batch-low` with the value `42000`.

Pod `report-runner` already exists in Namespace `f-batch`. Make it use the new PriorityClass, keeping its name, image and command. Recreate the Pod if you have to.

<details>
<summary>Hint</summary>

The priority of a Pod is immutable. `kubectl get -o yaml`, edit (also remove `priority`), `kubectl replace --force`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass f-batch-low --value=42000
kubectl -n f-batch delete pod report-runner --grace-period=1
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: report-runner, namespace: f-batch}
spec:
  priorityClassName: f-batch-low
  containers:
    - name: runner
      image: busybox:1.36
      command: [sleep, infinity]
EOF
```

</details>
