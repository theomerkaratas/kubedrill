# Run a Job several times in parallel

In Namespace `ckad-job-parallel` create a Job `report` with image `busybox:1.36` that runs `echo done`, has to complete **4** times, runs **2** Pods at a time and has a `backoffLimit` of **2**.

<details>
<summary>Hint 1</summary>

`kubectl create job` has no flags for the counts. Create the YAML with `--dry-run=client -o yaml` and add the fields.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-job-parallel create job report --image=busybox:1.36 --dry-run=client -o yaml -- echo done > /course/ckad/job-parallel/job.yaml
sed -i 's/^spec:/spec:\n  completions: 4\n  parallelism: 2\n  backoffLimit: 2/' /course/ckad/job-parallel/job.yaml
kubectl apply -f /course/ckad/job-parallel/job.yaml
```

Check the YAML before you apply it: `completions`, `parallelism` and `backoffLimit` are fields of the Job `spec`, not of the Pod template.

</details>
