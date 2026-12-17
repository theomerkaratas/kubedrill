# Build a repository index

`/course/sc104/publish/2/repo` contains a packaged chart. It will be served at `https://charts.example.test/stable`.

Generate the repository index in that directory, with download URLs for that address.

<details>
<summary>Hint</summary>

`helm repo index --help`

</details>

<details>
<summary>Show solution</summary>

```bash
helm repo index /course/sc104/publish/2/repo --url https://charts.example.test/stable
```

</details>
