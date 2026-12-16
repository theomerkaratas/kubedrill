# Remove the experiments

Namespace `lab36` is full of Releases. Everything whose name **starts with** `tmp-` was an experiment and can go.

1. List only the Releases in Namespace `lab36` whose name starts with `tmp-`
2. Uninstall those Releases, and no others

<details>
<summary>Hint 1</summary>

`helm list` can filter by name with a regular expression. Watch out for names which contain `tmp-` but don't start with it.

</details>

<details>
<summary>Hint 2</summary>

`helm list -n lab36 --filter '^tmp-' -q` prints just the names, ready to pass to `helm uninstall`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n lab36
helm list -n lab36 --filter '^tmp-'

helm uninstall -n lab36 $(helm list -n lab36 --filter '^tmp-' -q)
helm list -n lab36
```

`--filter` takes a regular expression, so the `^` matters. `-q` prints only the names, and `helm uninstall` accepts several names at once.

</details>
