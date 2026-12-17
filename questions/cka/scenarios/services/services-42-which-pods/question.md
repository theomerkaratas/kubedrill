# Who is behind it?

Write the names of the Pods that currently back Service `pool` in `services-42`, one per line, to `/course/services/42/backends.txt`.

<details>
<summary>Hint</summary>

Read the selector of the Service and list Pods with it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-42 get pods -l in-pool=yes -o name | cut -d/ -f2 > /course/services/42/backends.txt
```

</details>
