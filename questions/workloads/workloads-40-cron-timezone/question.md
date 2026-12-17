# Nine o'clock in Istanbul

Create CronJob `standup` in `workloads-40` (image `busybox:1.36`, command `echo standup`) running at `09:00` on weekdays in the time zone `Europe/Istanbul`.

<details>
<summary>Hint</summary>

`spec.timeZone`, and weekdays are `1-5`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: batch/v1
kind: CronJob
metadata: {name: standup, namespace: workloads-40}
spec:
  schedule: "0 9 * * 1-5"
  timeZone: Europe/Istanbul
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: Never
          containers: [{name: c, image: "busybox:1.36", command: [echo, standup]}]
YAML
```

</details>
