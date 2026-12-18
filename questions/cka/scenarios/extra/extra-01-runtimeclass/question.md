# RuntimeClass on a chosen node

In Namespace `extra-rc`, create a **RuntimeClass** `fast` with handler `runc`. Pods that use it must only be scheduled on nodes labelled `kubedrill.io/disk=ssd`.

Label node `cka-worker` that way, then create Pod `batch-runner` in Namespace `extra-rc` (image `busybox:1.36`, command `sleep 1d`) which uses the RuntimeClass.

The Pod must be running on `cka-worker`.

<details>
<summary>Hint</summary>

A RuntimeClass can carry `scheduling.nodeSelector`; it is merged into the Pod when the Pod is created.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/disk=ssd
kubectl apply -f - <<'EOF'
apiVersion: node.k8s.io/v1
kind: RuntimeClass
metadata: {name: fast}
handler: runc
scheduling:
  nodeSelector: {kubedrill.io/disk: ssd}
---
apiVersion: v1
kind: Pod
metadata: {name: batch-runner, namespace: extra-rc}
spec:
  runtimeClassName: fast
  terminationGracePeriodSeconds: 0
  containers:
    - {name: main, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n extra-rc wait --for=condition=Ready pod/batch-runner --timeout=120s
```

</details>
