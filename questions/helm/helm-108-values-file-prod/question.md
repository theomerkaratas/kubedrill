# A values file for production

Install `/course/helm/108/chart` as `web` in Namespace `helm-108` using `/course/helm/108/prod.yaml`, but with the message `black-friday` instead of the one in the file.

<details>
<summary>Hint</summary>

Use both flags in one command.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install web /course/helm/108/chart -n helm-108 -f /course/helm/108/prod.yaml --set message=black-friday
```

</details>
