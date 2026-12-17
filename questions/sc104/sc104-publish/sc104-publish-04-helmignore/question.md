# Keep a file out of the package

The chart `/course/sc104/publish/4/hello` contains `local-secrets.env`, which must never be published.

Make sure it is excluded from packages of this chart, **without deleting it**, and build the package into `/course/sc104/publish/4/dist`.

<details>
<summary>Hint</summary>

Create `.helmignore` in the chart directory, then `helm package <chart> -d <dir>`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'local-secrets.env' >> /course/sc104/publish/4/hello/.helmignore
helm package /course/sc104/publish/4/hello -d /course/sc104/publish/4/dist
```

</details>
