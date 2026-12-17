# A values file and a --set

A small chart is in `/course/hz64/chart`. A colleague prepared `/course/hz64/prod.yaml`. Install release `app` in Namespace `hz64` using that file, **but with 2 replicas**. Do not edit the file.

<details>
<summary>Hint 1</summary>

Pass both `-f` and `--set`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install app /course/hz64/chart -n hz64 -f /course/hz64/prod.yaml --set replicas=2
```

The message came from the file and the replicas from `--set`, which wins regardless of the order on the command line.

</details>
