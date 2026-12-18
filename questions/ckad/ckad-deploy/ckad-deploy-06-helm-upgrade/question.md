# Upgrade a release

Release `shop` of the chart in `/course/ckad/helm-upgrade/hello` is installed in Namespace `ckad-helm-upgrade`. Upgrade it so that it has **3** replicas and the message `sale`. Then write the number of the current revision of the release into `/course/ckad/helm-upgrade/revision.txt`.

<details>
<summary>Hint 1</summary>

`helm list -n ckad-helm-upgrade` shows the revision.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade shop /course/ckad/helm-upgrade/hello -n ckad-helm-upgrade --set replicas=3 --set message=sale
helm list -n ckad-helm-upgrade --filter '^shop$' | awk 'NR==2{print $3}' > /course/ckad/helm-upgrade/revision.txt
```

</details>
