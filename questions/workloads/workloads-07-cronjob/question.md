# Run something on a schedule

In Namespace `wl07`:

1. Create a CronJob `cleanup`, image `busybox:1.36`, command `echo clean`, which runs **every 15 minutes**
2. Without waiting, create a Job `cleanup-now` **from that CronJob** and let it finish

<details>
<summary>Hint 1</summary>

`kubectl create cronjob --help`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n wl07 create job cleanup-now --from=cronjob/cleanup`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl07 create cronjob cleanup --image=busybox:1.36 --schedule='*/15 * * * *' -- echo clean
kubectl -n wl07 create job cleanup-now --from=cronjob/cleanup
kubectl -n wl07 wait --for=condition=Complete job/cleanup-now --timeout=180s
```

`--from` copies the Job template out of the CronJob. It is the fastest way to find out whether a CronJob works at all.

</details>
