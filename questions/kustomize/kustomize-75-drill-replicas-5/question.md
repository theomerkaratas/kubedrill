# Drill: Set replicas with kustomize (5/5)

`/course/drkue75/app` contains a kustomization with Deployment `web`. Using the `replicas` field, deploy it with **6 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue75/app/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 6
EOF
kubectl apply -k /course/drkue75/app
```

Try the next repetition without looking at the solution.

</details>
