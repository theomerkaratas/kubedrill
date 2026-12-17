# Drill: Default memory with a LimitRange (4/5)

In Namespace `dradn19` create a LimitRange `api` that gives containers a default memory request of `96Mi` and a default memory limit of `192Mi`.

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
metadata: {name: api, namespace: dradn19}
spec:
  limits:
    - type: Container
      default: {memory: 192Mi}
      defaultRequest: {memory: 96Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
