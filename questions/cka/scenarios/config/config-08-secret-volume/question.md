# A Secret as a read-only file

Secret `db` exists in Namespace `cf08`. Create a Pod `app`, image `busybox:1.36`, command `sleep 1d`, which has the Secret mounted **read-only** at `/etc/creds`, with file mode `0400`.

<details>
<summary>Hint 1</summary>

`volumes[].secret.secretName` and `defaultMode`

</details>

<details>
<summary>Hint 2</summary>

`readOnly: true` goes on the volumeMount.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf08}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: creds, secret: {secretName: db, defaultMode: 0400}}]
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: creds, mountPath: /etc/creds, readOnly: true}]
EOF
kubectl -n cf08 wait --for=condition=Ready pod/app --timeout=180s
```

In `kubectl get pod -o yaml` the mode shows as `256`. That is the same number: 0400 octal is 256 decimal.

</details>
