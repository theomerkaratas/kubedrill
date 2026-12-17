# Annotate everything

Add the annotation `team: platform` to every resource rendered from `/course/kustomize/105/app`, using the kustomization, and apply it.

<details>
<summary>Hint</summary>

`commonAnnotations:`

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'commonAnnotations:\n  team: platform\n' >> /course/kustomize/105/app/kustomization.yaml
kubectl apply -k /course/kustomize/105/app
```

</details>
