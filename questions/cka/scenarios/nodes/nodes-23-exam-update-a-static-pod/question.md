# Update a static Pod

Static Pod `nx-banner` on the control plane must run image `httpd:2-alpine`. Change it so that it survives a kubelet restart.

<details>
<summary>Hint</summary>

`kubectl edit` won't stick for a mirror Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|image: .*|image: httpd:2-alpine|' /etc/kubernetes/manifests/nx-banner.yaml
```

</details>
