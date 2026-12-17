# Secret files with strict permissions

Secret `deploy-key` exists in Namespace `cx-ssh`. Create Pod `syncer` (image `busybox:1.36`, command `sleep 1d`) which mounts it read-only at `/keys`, with file mode `0400`.

<details>
<summary>Hint</summary>

`defaultMode` on the secret volume.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: syncer, namespace: cx-ssh}
spec:
  volumes:
    - name: k
      secret: {secretName: deploy-key, defaultMode: 0400}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: k, mountPath: /keys, readOnly: true}]}
EOF
```

</details>
