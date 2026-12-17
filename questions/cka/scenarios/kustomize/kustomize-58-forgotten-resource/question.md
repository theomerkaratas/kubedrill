# The file is there, the object is not

`/course/kz58/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz58`. Nothing is applied yet. Somebody added `/course/kz58/app/quota.yaml`, but the ResourceQuota never shows up in the cluster. Fix that and apply.

<details>
<summary>Hint 1</summary>

Compare `ls` with the `resources:` list.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i '/- service.yaml/a\  - quota.yaml' /course/kz58/app/kustomization.yaml
kubectl apply -k /course/kz58/app
```

`kubectl kustomize <dir>` shows you what would be applied, before you apply it.

</details>
