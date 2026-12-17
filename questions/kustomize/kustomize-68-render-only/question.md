# Show me first, apply nothing

`/course/kz68/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz68`. Nothing is applied yet. A reviewer wants to see the final YAML before anything happens. Render it into `/course/kz68/out.yaml`. **Do not apply anything.**

<details>
<summary>Hint 1</summary>

Redirect the output of `kubectl kustomize`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl kustomize /course/kz68/app > /course/kz68/out.yaml
```

`kubectl diff -k` is the next step up: it shows what would change compared to the cluster.

</details>
