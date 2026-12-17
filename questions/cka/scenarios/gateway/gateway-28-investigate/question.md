# Which route owns this hostname?

There are several HTTPRoutes in Namespace `gw28`. Find the one for `pay.example.com` and write **the name of the Service it sends traffic to** into `/course/gw28/service.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n gw28 get httproutes.gateway.networking.k8s.io -o yaml`

</details>

<details>
<summary>Hint 2</summary>

Look at `spec.hostnames`, then at `spec.rules[].backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gw28 get httproutes.gateway.networking.k8s.io -o custom-columns=NAME:.metadata.name,HOSTS:.spec.hostnames,BACKEND:.spec.rules[0].backendRefs[0].name
echo checkout-v2 > /course/gw28/service.txt
```

The route was called `misc`. Names are not evidence; hostnames are.

</details>
