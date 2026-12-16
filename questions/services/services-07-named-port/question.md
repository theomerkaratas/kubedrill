# Target a port by name

Pod `api` in Namespace `sv07` (label `app=api`) has a container port named `http`. Create a Service `api` on port `80` whose `targetPort` is **that name**, not the number.

<details>
<summary>Hint 1</summary>

`kubectl expose pod --help`

</details>

<details>
<summary>Hint 2</summary>

`--target-port` accepts a name too.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv07 expose pod api --port=80 --target-port=http
```

Kubernetes resolves the name per Pod, so different Pods could even use different numbers behind the same Service.

</details>
