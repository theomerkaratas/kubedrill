# Drill: Default memory with a LimitRange (5/5)

In Namespace `dradn20` create a LimitRange `jobs` that gives containers a default memory request of `48Mi` and a default memory limit of `80Mi`.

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
metadata: {name: jobs, namespace: dradn20}
spec:
  limits:
    - type: Container
      default: {memory: 80Mi}
      defaultRequest: {memory: 48Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
