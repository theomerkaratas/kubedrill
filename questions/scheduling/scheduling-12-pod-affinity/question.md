# Keep two Pods together

Pod `cache` (label `app=cache`) is running in Namespace `sc12`. Create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) that is **required** to run on the same node, using Pod affinity.

<details>
<summary>Hint 1</summary>

Same structure as anti-affinity, under `podAffinity`. No `nodeName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sc12}
spec:
  terminationGracePeriodSeconds: 0
  affinity:
    podAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - topologyKey: kubernetes.io/hostname
          labelSelector:
            matchLabels: {app: cache}
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n sc12 wait --for=condition=Ready pod --all --timeout=180s
```

If `cache` did not exist, this Pod would stay Pending.

</details>
