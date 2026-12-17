# List what is installed

Write the names of all releases in Namespace `helm-109`, one per line, to `/course/helm/109/releases.txt`.

<details>
<summary>Hint</summary>

`helm list -q`

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n helm-109 -q > /course/helm/109/releases.txt
```

</details>
