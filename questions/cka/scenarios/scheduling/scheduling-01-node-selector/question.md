# Put a Pod on a labelled node

1. Label node `cka-worker` with `kubedrill.io/disk=ssd`
2. Create a Pod `app` in Namespace `sc01`, image `busybox:1.36`, command `sleep 1d`, which can **only** run on nodes with that label

<details>
<summary>Hint 1</summary>

`kubectl label node ...`

</details>

<details>
<summary>Hint 2</summary>

`spec.nodeSelector` is a simple map of labels.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/disk=ssd --overwrite
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sc01}
spec:
  terminationGracePeriodSeconds: 0
  nodeSelector: {kubedrill.io/disk: ssd}
  containers:
    - {name: app, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n sc01 wait --for=condition=Ready pod/app --timeout=180s
```

If no node had the label, the Pod would stay `Pending` forever. `nodeSelector` is a hard rule.

</details>
