# Taint a node, tolerate the taint

1. Taint node `cka-worker` with `kubedrill.io/team=ml:NoSchedule`
2. Create a Pod `trainer` in Namespace `sc02`, image `busybox:1.36`, command `sleep 1d`, which is able to run on that node

(The taint is removed automatically when you prepare another scenario.)

<details>
<summary>Hint 1</summary>

`kubectl taint node cka-worker key=value:Effect`

</details>

<details>
<summary>Hint 2</summary>

`tolerations: [{key: ..., operator: Equal, value: ml, effect: NoSchedule}]`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/team=ml:NoSchedule --overwrite
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: trainer, namespace: sc02}
spec:
  terminationGracePeriodSeconds: 0
  tolerations: [{key: kubedrill.io/team, operator: Equal, value: ml, effect: NoSchedule}]
  containers:
    - {name: app, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n sc02 wait --for=condition=Ready pod/trainer --timeout=180s
```

The only other node is the control plane, which has its own taint, so without your toleration the Pod would have nowhere to go.

</details>
