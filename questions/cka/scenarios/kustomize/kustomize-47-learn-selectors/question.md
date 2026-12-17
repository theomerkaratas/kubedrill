# The label that breaks a live app

`/course/k47` is **already running** in Namespace `k47`. You are asked to put the label `team: blue` on the Deployment and on its Pods.

1. First do it the naive way: add `commonLabels: {team: blue}` and try to apply. Read the error
2. Now do it properly, so that it applies: label on the Deployment and on the Pods, selector unchanged

<details>
<summary>Hint 1</summary>

The error is about one of the three places. Which one did you not want to change anyway?

</details>

<details>
<summary>Hint 2</summary>

Use `labels` with `includeSelectors: false` and `includeTemplates: true`, and remove `commonLabels` again.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k47
cp kustomization.yaml /tmp/k47.yaml
echo 'commonLabels: {team: blue}' >> kustomization.yaml
kubectl apply -k . || echo "as expected: the selector is immutable"

cp /tmp/k47.yaml kustomization.yaml
cat >> kustomization.yaml <<EOF
labels:
  - pairs:
      team: blue
    includeSelectors: false
    includeTemplates: true
EOF
kubectl apply -k .
kubectl -n k47 rollout status deploy/web --timeout=120s
```

The first attempt tried to add `team: blue` to `spec.selector`, which can't change on an existing Deployment. The second writes the label only to places ① and ③.

</details>
