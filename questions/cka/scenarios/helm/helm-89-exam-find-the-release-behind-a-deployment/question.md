# Find the release behind a Deployment

A Deployment running image `nginx:1.25-alpine` was flagged by security. It was installed with Helm, in one of the Namespaces `hx-a` or `hx-b`. Upgrade **that release** (chart at `/course/helm-89/chart`) so it uses `image.tag=1.27-alpine`, keeping its other values. Don't change the other releases.

<details>
<summary>Hint</summary>

`kubectl get deploy -A -o wide`, then `helm list -A`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade metrics-ui /course/helm-89/chart -n hx-b --reuse-values --set image.tag=1.27-alpine
```

</details>
