# What is behind a Service?

Service `web` in Namespace `sv03` has some Pods behind it. Find out **how many addresses** it currently sends traffic to, and write the number into `/course/sv03/count.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n sv03 get endpointslices`

</details>

<details>
<summary>Hint 2</summary>

Compare with `kubectl -n sv03 get pods -o wide`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv03 get endpointslices -l kubernetes.io/service-name=web
echo 3 > /course/sv03/count.txt
```

Three replicas, all Ready, so three addresses. A Pod that fails its readiness probe would disappear from the list.

</details>
