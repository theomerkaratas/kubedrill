# Logs of a container that already died

The container of Pod `importer` in Namespace `mo02` crashed once and was restarted. It printed the reason before it died.

Save the logs of the **previous** container to `/course/mo02/crash.txt`.

<details>
<summary>Hint 1</summary>

`kubectl logs --help`

</details>

<details>
<summary>Hint 2</summary>

The flag is `--previous`, or `-p`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo02 logs importer --previous > /course/mo02/crash.txt
```

The current log says all is well. Only `--previous` shows why there was a restart.

</details>
