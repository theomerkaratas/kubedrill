# Bring back the green one

The theme of Release `homepage` in Namespace `team-gecko` has been changed several times. Marketing wants the **green** theme back, exactly as it was. Nobody remembers which revision that was.

1. Find the revision in which the value `color` was `green`
2. Roll the Release back to that revision

<details>
<summary>Hint 1</summary>

The history tells you how many revisions there are. You can read the values of each one.

</details>

<details>
<summary>Hint 2</summary>

`helm get values homepage -n team-gecko --revision <n>`, then `helm rollback homepage <n> -n team-gecko`

</details>

<details>
<summary>Show solution</summary>

```bash
helm history homepage -n team-gecko

for r in 1 2 3 4 5; do
  echo "revision $r: $(helm get values homepage -n team-gecko --revision $r -o json)"
done

helm rollback homepage 3 -n team-gecko
helm get values homepage -n team-gecko
```

`--revision` works with `helm get values`, `helm get manifest` and `helm status`. A rollback does not delete anything: it creates a new revision with the old content.

</details>
