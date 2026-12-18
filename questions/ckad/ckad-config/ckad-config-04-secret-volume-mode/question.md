# Mount a Secret with strict permissions

Secret `signing-key` in Namespace `ckad-secret-volume-mode` has the key `key.pem`.

Create a Pod `signer` (`busybox:1.36`, command `sleep 3600`) that mounts the Secret at `/etc/keys`. The files must have mode `0400`.

<details>
<summary>Hint 1</summary>

`defaultMode: 0400` belongs to the `secret` volume source.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: signer
  namespace: ckad-secret-volume-mode
spec:
  volumes:
    - name: keys
      secret:
        secretName: signing-key
        defaultMode: 0400
  containers:
    - name: signer
      image: busybox:1.36
      command: ["sleep", "3600"]
      volumeMounts:
        - name: keys
          mountPath: /etc/keys
          readOnly: true
YAML
```

</details>
