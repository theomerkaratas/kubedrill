# Find and remove a vulnerable release

Several teams have installed Helm releases in their own Namespaces. One of the releases deploys the image `localhost/kubedrill/banner:v1`, which has a known vulnerability.

Find that release and uninstall it. Leave all other releases alone.

<details>
<summary>Hint</summary>

`helm list -A`, and `kubectl get deploy -A -o wide` shows the images.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get deploy -A -o wide | grep 'banner:v1'
helm uninstall harbor-page -n g-team-b
```

</details>
