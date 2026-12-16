# Remove a vulnerable application

The security team reported a vulnerability in **podinfo application version 6.6.0**. Several teams deploy podinfo with Helm, in different Namespaces.

1. Find the Helm Release that runs application version `6.6.0`
2. Write its Namespace and name to `/course/5/release.txt` in the format `namespace/release`
3. Uninstall that Release
4. Do not touch any other Release

<details>
<summary>Hint 1</summary>

`helm list` only looks at one Namespace by default. One of its columns shows the version of the application.

</details>

<details>
<summary>Hint 2</summary>

`helm list -A` and read the `APP VERSION` column, then `helm uninstall <release> -n <ns>`

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -A                      # look at the APP VERSION column
echo 'payments-test/invoice-preview' > /course/5/release.txt
helm uninstall invoice-preview -n payments-test
helm list -A
```

Without `-A`, `helm list` only shows the current Namespace and you would find nothing.

</details>
