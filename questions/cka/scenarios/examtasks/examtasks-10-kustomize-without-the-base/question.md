# Scale production only

The application in `/course/exam-tasks/10` is deployed with Kustomize to Namespaces `notes-staging` and `notes-prod`, with 1 replica each.

Production needs **3** replicas. Make the change in the Kustomize configuration and apply it.

**Constraints**
- Do **not** modify anything in `/course/exam-tasks/10/base`
- Staging must stay at 1 replica
- The change must survive the next `kubectl apply -k`, so `kubectl scale` is not a solution

<details>
<summary>Hint</summary>

`replicas:` is a top-level field of `kustomization.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/exam-tasks/10/prod/kustomization.yaml <<'EOF'
replicas:
  - name: notes
    count: 3
EOF
kubectl apply -k /course/exam-tasks/10/prod
```

</details>
