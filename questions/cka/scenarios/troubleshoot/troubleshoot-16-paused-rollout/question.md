# I already updated it

A colleague updated Deployment `blog` in Namespace `ts-blog` to `nginx:1.27-alpine`. The command succeeded and the Deployment shows the new image, but the running Pod still uses `1.25`.

Find out why and complete the update.

<details>
<summary>Hint 1</summary>

Read all of `kubectl -n ts-blog describe deployment blog`, and try `kubectl -n ts-blog rollout status deployment/blog`.

</details>

<details>
<summary>Hint 2</summary>

Deployments can be paused. Changes to a paused Deployment are recorded, but not rolled out.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-blog get deployment blog -o jsonpath='{.spec.paused}{"\n"}'

kubectl -n ts-blog rollout resume deployment/blog
kubectl -n ts-blog rollout status deployment/blog --timeout=150s
```

Pausing is useful to batch several changes into one rollout, and easy to forget afterwards.

</details>
