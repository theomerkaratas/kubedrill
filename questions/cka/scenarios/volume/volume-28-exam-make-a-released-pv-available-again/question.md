# Make a Released PV available again

PersistentVolume `vx-reuse` is in phase `Released` because its old claim was deleted. The data on it is still wanted. Make the PV `Available` again **without deleting it**.

<details>
<summary>Hint</summary>

Look at `spec.claimRef`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch pv vx-reuse --type=json -p '[{"op":"remove","path":"/spec/claimRef"}]'
```

</details>
