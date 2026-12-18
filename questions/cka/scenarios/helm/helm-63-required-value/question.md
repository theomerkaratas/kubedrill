# A chart that will not install

A small chart is in `/course/hz63/chart`. Try to install it as release `app` in Namespace `hz63` and read the error. Then install it with whatever it asks for, using the value `platform`.

<details>
<summary>Hint 1</summary>

The error message names the missing value.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install app /course/hz63/chart -n hz63 --set owner=platform
```

`required` turns a silent empty field into an error at install time.

</details>
