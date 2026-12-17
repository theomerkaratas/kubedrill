# Grow a claim

PersistentVolume `h-mango-pv` has a capacity of `200Mi` and uses StorageClass `h-mango-sc`. PersistentVolumeClaim `mango-claim` in Namespace `h-mango` is bound to it and requests `60Mi`.

Increase the request of the claim to `110Mi`. It must still be `Bound` to the same volume.

Note: `kubectl get pvc` shows the capacity of the volume. The value to change is `spec.resources.requests.storage`.

<details>
<summary>Hint</summary>

A claim can grow in place if its StorageClass has `allowVolumeExpansion: true`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-mango patch pvc mango-claim -p '{"spec":{"resources":{"requests":{"storage":"110Mi"}}}}'
```

</details>
