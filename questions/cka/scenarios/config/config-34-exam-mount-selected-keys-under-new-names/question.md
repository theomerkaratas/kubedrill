# Mount selected keys under new names

ConfigMap `dashboards` in Namespace `cx-grafana` has the keys `prod` and `draft`. Create Pod `viewer` (image `busybox:1.36`, command `sleep 1d`) which sees **only** the key `prod`, as the file `/dash/main.json`.

<details>
<summary>Hint</summary>

`items` with `key` and `path`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: viewer, namespace: cx-grafana}
spec:
  volumes:
    - name: d
      configMap:
        name: dashboards
        items: [{key: prod, path: main.json}]
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: d, mountPath: /dash}]}
EOF
```

</details>
