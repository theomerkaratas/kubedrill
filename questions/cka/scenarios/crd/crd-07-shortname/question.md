# Give a type a short name

Typing `backups` all day is tiring. Add the short name `bkcr07` to the CRD `backups.cr07.example.com`, and confirm that `kubectl -n cr07 get bkcr07` works.

<details>
<summary>Hint 1</summary>

It goes under `spec.names`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl patch crd ... --type=merge -p '{"spec":{"names":{"shortNames":["bkcr07"]}}}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd backups.cr07.example.com --type=merge -p '{"spec":{"names":{"shortNames":["bkcr07"]}}}'
sleep 3
```

It can take a few seconds until kubectl notices, because it caches the list of types.

</details>
