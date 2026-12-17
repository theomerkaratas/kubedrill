# A release nobody can find

A release called `forgotten` is running **in some Namespace**, and it should not be. Find it and uninstall it. Leave release `app` in Namespace `hz67` alone.

<details>
<summary>Hint 1</summary>

`helm list -A`

</details>

<details>
<summary>Show solution</summary>

```bash
helm uninstall forgotten -n hz67-attic --wait
```

An empty `helm list` rarely means there are no releases. Usually it means the wrong Namespace.

</details>
