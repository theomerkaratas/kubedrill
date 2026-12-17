# Keep two Pods apart

Create a Pod `app` in Namespace `sc11` (image `busybox:1.36`, command `sleep 1d`) with a **required** anti-affinity: it must not share a node with Pods labelled `app=noisy`.

<details>
<summary>Hint 1</summary>

`affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sc11}
spec:
  terminationGracePeriodSeconds: 0
  affinity:
    podAntiAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - topologyKey: kubernetes.io/hostname
          labelSelector:
            matchLabels: {app: noisy}
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
```

With `preferred` instead of `required`, the scheduler would be allowed to ignore the rule.

</details>
