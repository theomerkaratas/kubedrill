# Add a version to an existing repository

`/course/sc104/publish/3/published-index.yaml` is the live index of `https://charts.example.test`, listing `hello` 0.1.0. You built 0.2.0, which is the only package in `/course/sc104/publish/3/new`.

Create `/course/sc104/publish/3/new/index.yaml` which lists both 0.1.0 and 0.2.0.

<details>
<summary>Hint</summary>

You need `--url` for the new entry and `--merge` for the old one.

</details>

<details>
<summary>Show solution</summary>

```bash
helm repo index /course/sc104/publish/3/new --url https://charts.example.test --merge /course/sc104/publish/3/published-index.yaml
```

</details>
