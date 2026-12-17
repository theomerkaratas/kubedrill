# Drill: Default memory with a LimitRange (1/5)

In Namespace `dradn16` create a LimitRange `small` that gives containers a default memory request of `32Mi` and a default memory limit of `64Mi`.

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
metadata: {name: small, namespace: dradn16}
spec:
  limits:
    - type: Container
      default: {memory: 64Mi}
      defaultRequest: {memory: 32Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
