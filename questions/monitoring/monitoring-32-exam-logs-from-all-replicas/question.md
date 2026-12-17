# Logs from all replicas

Deployment `beacon` in Namespace `mx-fleet` has 3 replicas with label `app=beacon`. Save the logs of **all** of them, each line prefixed with its Pod name, to `/course/monitoring-32/all.log`.

<details>
<summary>Hint</summary>

`kubectl logs -l` has a `--prefix` flag.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-fleet logs -l app=beacon --prefix > /course/monitoring-32/all.log
```

</details>
