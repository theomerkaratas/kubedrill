# Drill: Default memory with a LimitRange (2/5)

In Namespace `dradn17` create a LimitRange `web` that gives containers a default memory request of `64Mi` and a default memory limit of `128Mi`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: LimitRange
metadata: {name: web, namespace: dradn17}
spec:
  limits:
    - type: Container
      default: {memory: 128Mi}
      defaultRequest: {memory: 64Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
