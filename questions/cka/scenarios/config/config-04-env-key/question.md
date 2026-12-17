# One key, under another name

ConfigMap `settings` in Namespace `cf04` has keys `COLOR` and `MODE`. Create a Pod `app`, image `busybox:1.36`, command `sleep 1d`, which gets **only** `COLOR`, as an environment variable named `THEME_COLOR`.

<details>
<summary>Hint 1</summary>

Use `env`, not `envFrom`.

</details>

<details>
<summary>Hint 2</summary>

`valueFrom.configMapKeyRef` needs `name` and `key`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf04}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      env:
        - name: THEME_COLOR
          valueFrom: {configMapKeyRef: {name: settings, key: COLOR}}
EOF
kubectl -n cf04 wait --for=condition=Ready pod/app --timeout=180s
```

`envFrom` would have injected both keys, under their original names.

</details>
