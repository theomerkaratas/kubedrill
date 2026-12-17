# Pod level or container level?

Create a Pod `app` in Namespace `se02` with two containers, `main` and `helper` (both `busybox:1.36`, `sleep 1d`). `main` must run as UID `1000` and `helper` as UID `2000`. Set 1000 on the Pod and override it for `helper`.

<details>
<summary>Hint 1</summary>

Two `securityContext` blocks, at different levels.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se02}
spec:
  terminationGracePeriodSeconds: 0
  securityContext: {runAsUser: 1000}
  containers:
    - {name: main, image: "busybox:1.36", command: [sleep, 1d]}
    - {name: helper, image: "busybox:1.36", command: [sleep, 1d], securityContext: {runAsUser: 2000}}
EOF
kubectl -n se02 wait --for=condition=Ready pod --all --timeout=180s
```

This is the precedence rule that exam questions like to hide in.

</details>
