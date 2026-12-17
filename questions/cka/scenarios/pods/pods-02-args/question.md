# Only change the arguments

Create a Pod `app` in Namespace `pd02` with image `nginx:1.27-alpine`. Do not set `command`. Set the `args` to `nginx-debug`, `-g`, `daemon off;`.

<details>
<summary>Hint 1</summary>

Write the YAML: `args: ["nginx-debug", "-g", "daemon off;"]`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd02}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: nginx:1.27-alpine
      args: ["nginx-debug", "-g", "daemon off;"]
EOF
```

The entrypoint script of the image still runs, and receives these as its arguments.

</details>
