# Drill: Set replicas with kustomize (1/5)

`/course/drkue71/app` contains a kustomization with Deployment `web`. Using the `replicas` field, deploy it with **2 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue71/app/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 2
EOF
kubectl apply -k /course/drkue71/app
```

Try the next repetition without looking at the solution.

</details>
