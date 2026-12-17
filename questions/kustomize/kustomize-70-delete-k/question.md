# Remove exactly what this directory created

The kustomization in `/course/kz70/app` is applied in Namespace `kz70`. There is also a Deployment `keep-me` there, which belongs to somebody else. **Delete everything the kustomization created**, and nothing more.

<details>
<summary>Hint 1</summary>

`kubectl delete -k`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl delete -k /course/kz70/app
```

Deleting the Namespace would have taken `keep-me` with it.

</details>
