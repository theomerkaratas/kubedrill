# Config as files

ConfigMap `settings` exists in Namespace `cf05`. Create a Pod `app`, image `busybox:1.36`, command `sleep 1d`, which has it mounted as files in `/etc/settings`.

<details>
<summary>Hint 1</summary>

A volume of type `configMap`, plus a `volumeMount`.

</details>

<details>
<summary>Hint 2</summary>

Docs: "Configure a Pod to Use a ConfigMap".

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf05}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: cfg, configMap: {name: settings}}]
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: cfg, mountPath: /etc/settings}]
EOF
kubectl -n cf05 wait --for=condition=Ready pod/app --timeout=180s
```

Try `kubectl -n cf05 exec app -- ls /etc/settings`.

</details>
