# Move an app to persistent storage

Deployment `wiki` in Namespace `wiki` keeps its pages in an `emptyDir`, and loses them on every restart. PersistentVolumeClaim `wiki-pages` has been created for it.

Make the Deployment store its data on that claim.

**Constraints**
- Do **not** modify or recreate PersistentVolumeClaim `wiki-pages`
- Do **not** delete the Deployment, and keep the mount path as it is

<details>
<summary>Hint</summary>

`kubectl edit deploy wiki`: only the volume definition changes. A claim with `WaitForFirstConsumer` stays Pending until a Pod uses it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wiki patch deploy wiki --type=json -p '[{"op":"replace","path":"/spec/template/spec/volumes/0","value":{"name":"pages","persistentVolumeClaim":{"claimName":"wiki-pages"}}}]'
```

</details>
