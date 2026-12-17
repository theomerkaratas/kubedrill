# Drill: Set replicas with kustomize (4/5)

`/course/drkue74/app` contains a kustomization with Deployment `web`. Using the `replicas` field, deploy it with **5 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue74/app/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 5
EOF
kubectl apply -k /course/drkue74/app
```

Try the next repetition without looking at the solution.

</details>
