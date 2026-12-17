# Several sources in one directory

Namespace `vo15` has ConfigMap `public` and Secret `private`. Create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) which sees the files of **both** in `/data`, through one projected volume.

<details>
<summary>Hint 1</summary>

One volume, `projected.sources` with two items.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: vo15}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: data, projected: {sources: [{configMap: {name: public}}, {secret: {name: private}}]}}]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: data, mountPath: /data}]}]
EOF
kubectl -n vo15 wait --for=condition=Ready pod --all --timeout=180s
```

`ls /data` in the Pod shows both files side by side.

</details>
