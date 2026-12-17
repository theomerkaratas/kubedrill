# A Pod that needs no token

Create a Pod `app` in Namespace `rb13` (image `busybox:1.36`, command `sleep 1d`) which gets **no ServiceAccount token mounted**.

<details>
<summary>Hint 1</summary>

`automountServiceAccountToken`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: rb13}
spec:
  terminationGracePeriodSeconds: 0
  automountServiceAccountToken: false
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
```

The field also exists on the ServiceAccount, to set it for all Pods that use it.

</details>
