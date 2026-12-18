# A release whose Pod never starts

Release `shop` in Namespace `sc104-testing-3` was installed from `/course/sc104/testing/3/hello`, but its Pod never starts. It should run `nginx:1.27-alpine` and keep the message `open`.

Fix it through Helm, so that the release itself is correct.

<details>
<summary>Hint</summary>

`helm get values shop -n sc104-testing-3`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values shop -n sc104-testing-3
helm upgrade shop /course/sc104/testing/3/hello -n sc104-testing-3 --reuse-values --set image.tag=1.27-alpine
```

</details>
