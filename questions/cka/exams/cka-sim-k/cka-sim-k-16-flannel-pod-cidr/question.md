# Set the Pod CIDR of a flannel manifest

A trimmed-down flannel manifest is in `/course/sim-k/16/kube-flannel.yml`. It still carries the default Pod network.

Change the network to `10.213.0.0/16` and deploy the manifest. Its DaemonSet must become ready.

(The lab cluster already has a CNI plugin, so this manifest only runs a placeholder container and does not replace it.)

<details>
<summary>Hint</summary>

Look for `net-conf.json` in the ConfigMap.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-k/16/kube-flannel.yml
sed -i 's|10.244.0.0/16|10.213.0.0/16|' $f
kubectl apply -f $f
kubectl -n k-flannel rollout status daemonset kube-flannel-ds --timeout=180s
```

</details>
