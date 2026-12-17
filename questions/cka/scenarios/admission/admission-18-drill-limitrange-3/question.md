# Drill: Default memory with a LimitRange (3/5)

In Namespace `dradn18` create a LimitRange `batch` that gives containers a default memory request of `128Mi` and a default memory limit of `256Mi`.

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
metadata: {name: batch, namespace: dradn18}
spec:
  limits:
    - type: Container
      default: {memory: 256Mi}
      defaultRequest: {memory: 128Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
