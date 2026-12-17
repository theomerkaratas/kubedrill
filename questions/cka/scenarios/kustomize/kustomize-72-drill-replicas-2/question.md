# Drill: Set replicas with kustomize (2/5)

`/course/drkue72/app` contains a kustomization with Deployment `web`. Using the `replicas` field, deploy it with **3 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue72/app/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 3
EOF
kubectl apply -k /course/drkue72/app
```

Try the next repetition without looking at the solution.

</details>
