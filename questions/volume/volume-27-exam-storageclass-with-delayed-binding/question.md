# StorageClass with delayed binding

Create StorageClass `vx-fast` using provisioner `rancher.io/local-path`, which only provisions a volume once a Pod uses the claim and which **keeps** the volume when the claim is deleted. It must not be the default class.

<details>
<summary>Hint</summary>

`volumeBindingMode` and `reclaimPolicy`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: vx-fast}
provisioner: rancher.io/local-path
volumeBindingMode: WaitForFirstConsumer
reclaimPolicy: Retain
EOF
```

</details>
