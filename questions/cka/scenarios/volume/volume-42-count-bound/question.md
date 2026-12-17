# Which claims are bound?

Write the names of the PersistentVolumeClaims in `volume-42` that are **Bound**, one per line, to `/course/volume/42/bound.txt`.

<details>
<summary>Hint</summary>

`--no-headers` and `awk`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n volume-42 get pvc --no-headers | awk '$2=="Bound"{print $1}' > /course/volume/42/bound.txt
```

</details>
