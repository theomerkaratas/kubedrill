# Keep the data

PersistentVolume `volume-37-pv` will delete its data when its claim goes away. Change it so that the volume is kept.

<details>
<summary>Hint</summary>

`spec.persistentVolumeReclaimPolicy` can be patched.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch pv volume-37-pv -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'
```

</details>
