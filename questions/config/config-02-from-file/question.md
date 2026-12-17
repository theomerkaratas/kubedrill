# A whole file as a ConfigMap

There is a file `/course/cf02/nginx-extra.conf`. Create a ConfigMap `proxy` in Namespace `cf02` which contains it under the key `default.conf`.

<details>
<summary>Hint 1</summary>

The key should not be the file name.

</details>

<details>
<summary>Hint 2</summary>

`--from-file=default.conf=/course/cf02/nginx-extra.conf`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf02 create configmap proxy --from-file=default.conf=/course/cf02/nginx-extra.conf
```

Without `default.conf=` in front of the path, the key would have been `nginx-extra.conf`.

</details>
