# Run something to completion

Create a Job `report` in Namespace `wl06`, image `busybox:1.36`, command `echo done`, which must complete successfully **3 times**, running **one Pod at a time**.

<details>
<summary>Hint 1</summary>

`kubectl create job report --image=busybox:1.36 --dry-run=client -o yaml -- echo done` gives you the skeleton.

</details>

<details>
<summary>Hint 2</summary>

Add `completions` and `parallelism` under `spec`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: batch/v1
kind: Job
metadata: {name: report, namespace: wl06}
spec:
  completions: 3
  parallelism: 1
  template:
    spec:
      restartPolicy: Never
      containers:
        - {name: report, image: "busybox:1.36", command: [echo, done]}
EOF
kubectl -n wl06 wait --for=condition=Complete job/report --timeout=180s
```

A Job needs `restartPolicy: Never` or `OnFailure`. `Always` would contradict "run until finished".

</details>
