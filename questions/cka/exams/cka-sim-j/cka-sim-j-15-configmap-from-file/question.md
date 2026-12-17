# A ConfigMap from a file

Create ConfigMap `mailer-settings` in Namespace `j-mailer` from the contents of the file `/course/sim-j/15/mailer.conf`. The key must be `mailer.conf`.

<details>
<summary>Hint</summary>

`kubectl create configmap --help`, see `--from-file`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-mailer create configmap mailer-settings --from-file=/course/sim-j/15/mailer.conf
```

</details>
