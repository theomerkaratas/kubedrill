# Which release runs that image?

Several Helm releases are installed across the Namespaces `j-team-red`, `j-team-green` and `j-team-blue`. One of them deploys the image `busybox:1.31`, which the security team has banned.

Find that release and uninstall it. Leave the other releases alone.

<details>
<summary>Hint</summary>

`helm list -A`, then `helm get manifest` for each release, or look at the images of the running Deployments.

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -A
kubectl get deploy -A -o custom-columns=NS:.metadata.namespace,NAME:.metadata.name,IMAGE:.spec.template.spec.containers[*].image | grep busybox:1.31
helm uninstall beacon -n j-team-green
```

</details>
