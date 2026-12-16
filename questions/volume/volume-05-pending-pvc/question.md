# Why won't it bind?

Pod `billing` in Namespace `vol-billing` never starts, because its claim `billing-pvc` is stuck in `Pending`. PersistentVolume `billing-pv` was created for this claim.

1. Find out why the claim does not bind to `billing-pv`
2. Fix the claim. Do not modify `billing-pv`
3. Make sure Pod `billing` is running

<details>
<summary>Hint 1</summary>

Put `kubectl get pv billing-pv -o yaml` and `kubectl -n vol-billing get pvc billing-pvc -o yaml` side by side.

</details>

<details>
<summary>Hint 2</summary>

Two things do not match: the size and the access mode. Most of a PVC spec is immutable, so it has to be recreated.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n vol-billing get pvc billing-pvc -o yaml > /tmp/pvc.yaml
sed -i 's/ReadWriteMany/ReadWriteOnce/; s/storage: 2Gi/storage: 1Gi/' /tmp/pvc.yaml

# The claim is in use by the Pod, so the Pod has to go first
kubectl -n vol-billing get pod billing -o yaml > /tmp/pod.yaml
kubectl -n vol-billing delete pod billing --now
kubectl -n vol-billing delete pvc billing-pvc
kubectl create -f /tmp/pvc.yaml
kubectl replace --force -f /tmp/pod.yaml
kubectl -n vol-billing wait --for=condition=Ready pod/billing --timeout=110s
```

A PV must offer every access mode the claim asks for and at least the requested size. A PVC which is mounted by a Pod is protected: deleting it hangs until the Pod is gone.

</details>
