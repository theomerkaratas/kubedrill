# Projected volume

ConfigMap `app-conf` and Secret `app-cred` exist in Namespace `vx-app`. Create Pod `combined` (image `busybox:1.36`, command `sleep 1d`) which sees the files of **both** in the single directory `/etc/app`, read-only.

<details>
<summary>Hint</summary>

A `projected` volume has a list of `sources`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: combined, namespace: vx-app}
spec:
  volumes:
    - name: all
      projected:
        sources:
          - configMap: {name: app-conf}
          - secret: {name: app-cred}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: all, mountPath: /etc/app, readOnly: true}]}
EOF
```

</details>
