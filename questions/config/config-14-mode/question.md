# File permissions of a mounted Secret

Create a Pod `app` in Namespace `cf14` (image `busybox:1.36`, command `sleep 1d`) that mounts Secret `key` at `/keys` with file mode `0400`.

<details>
<summary>Hint 1</summary>

`defaultMode` is a field of the `secret` volume source.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf14}
spec:
  terminationGracePeriodSeconds: 0
  volumes:
    - name: keys
      secret: {secretName: key, defaultMode: 0400}
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: keys, mountPath: /keys}]
EOF
kubectl -n cf14 wait --for=condition=Ready pod --all --timeout=180s
```

The API shows it as `256`, which is 0400 in decimal.

</details>
