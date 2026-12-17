# Add a line to /etc/hosts

Create a Pod `app` in Namespace `sv15` (image `busybox:1.36`, command `sleep 1d`) in which the name `old-erp` resolves to `10.20.30.40`.

<details>
<summary>Hint 1</summary>

`spec.hostAliases` is a list of `ip` and `hostnames`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sv15}
spec:
  terminationGracePeriodSeconds: 0
  hostAliases:
    - {ip: 10.20.30.40, hostnames: [old-erp]}
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n sv15 wait --for=condition=Ready pod --all --timeout=180s
```

`cat /etc/hosts` in the Pod shows the line at the bottom.

</details>
