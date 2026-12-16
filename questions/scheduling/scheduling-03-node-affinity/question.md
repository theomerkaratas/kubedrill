# Node affinity with a list of values

1. Label `cka-worker` with `kubedrill.io/zone=b`
2. Create a Pod `api` in Namespace `sc03`, image `busybox:1.36`, command `sleep 1d`, which is **required** to run on a node whose `kubedrill.io/zone` is `a` **or** `b`. Use node affinity

<details>
<summary>Hint 1</summary>

`spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution`

</details>

<details>
<summary>Hint 2</summary>

Copy the example from the docs page "Assign Pods to Nodes using Node Affinity" and use `operator: In`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/zone=b --overwrite
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: api, namespace: sc03}
spec:
  terminationGracePeriodSeconds: 0
  affinity:
    nodeAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        nodeSelectorTerms:
          - matchExpressions:
              - {key: kubedrill.io/zone, operator: In, values: [a, b]}
  containers:
    - {name: app, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n sc03 wait --for=condition=Ready pod/api --timeout=180s
```

`IgnoredDuringExecution` means: if the label disappears later, the running Pod is left alone.

</details>
