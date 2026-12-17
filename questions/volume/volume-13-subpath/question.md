# Mount one file, not a whole directory

ConfigMap `settings` in Namespace `vo13` has a key `app.conf`. Create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) that has it as the single file `/etc/app.conf`, using `subPath`.

<details>
<summary>Hint 1</summary>

Both `mountPath` and `subPath` go into the volumeMount.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: vo13}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: cfg, configMap: {name: settings}}]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: cfg, mountPath: /etc/app.conf, subPath: app.conf}]}]
EOF
kubectl -n vo13 wait --for=condition=Ready pod --all --timeout=180s
```

One catch: a file mounted with `subPath` is not updated when the ConfigMap changes.

</details>
