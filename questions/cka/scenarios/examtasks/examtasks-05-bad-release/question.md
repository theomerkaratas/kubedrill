# A release broke production

Someone released a new version of Deployment `web` in Namespace `storefront` ten minutes ago and the new Pods do not start.

Return the Deployment to the last working version, with all 3 replicas ready.

**Constraints**
- Do **not** delete or recreate the Deployment
- Do **not** change the number of replicas

<details>
<summary>Hint</summary>

`kubectl rollout history deploy web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n storefront rollout undo deploy web
```

</details>
