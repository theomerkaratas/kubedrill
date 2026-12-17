# Stop a CronJob without deleting it

CronJob `backup` in Namespace `wl14` must not start any new Jobs for now. Do not delete it.

<details>
<summary>Hint 1</summary>

Patch one boolean.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl14 patch cronjob backup -p '{"spec":{"suspend":true}}'
```

Jobs that are already running are not stopped by this.

</details>
