# Tolerate a problem for a while

Create a Pod `app` in Namespace `sc13` (image `busybox:1.36`, command `sleep 1d`) that stays on a node tainted `node.kubernetes.io/unreachable:NoExecute` for **30 seconds** only.

<details>
<summary>Hint 1</summary>

A toleration with `operator: Exists`, `effect: NoExecute` and `tolerationSeconds`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sc13}
spec:
  terminationGracePeriodSeconds: 0
  tolerations:
    - {key: node.kubernetes.io/unreachable, operator: Exists, effect: NoExecute, tolerationSeconds: 30}
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
```

Kubernetes adds this toleration to every Pod by itself, with 300 seconds. You shortened it.

</details>
