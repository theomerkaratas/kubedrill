# Logs without looking up a Pod name

Deployment `worker` in Namespace `mo14` printed a queue name at startup. Save its logs to `/course/mo14/worker.txt`, addressing it **as a Deployment**.

<details>
<summary>Hint 1</summary>

`deploy/worker`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo14 logs deploy/worker > /course/mo14/worker.txt
```

With several replicas this reads only one of them. For all, use a label selector.

</details>
