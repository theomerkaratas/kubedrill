# What lives outside Namespaces?

Save the names of all **non-namespaced** resources of the core API group to `/course/api/38/cluster-scoped.txt` (`-o name`).

<details>
<summary>Hint</summary>

`--namespaced=false --api-group=''`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl api-resources --namespaced=false --api-group='' -o name > /course/api/38/cluster-scoped.txt
```

</details>
