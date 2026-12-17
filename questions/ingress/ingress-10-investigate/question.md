# Who serves this hostname?

There are several Ingresses in Namespace `ig10`. Find the one responsible for `pay.example.com` and write **the name of the Service it sends traffic to** into `/course/ig10/service.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n ig10 get ingress`

</details>

<details>
<summary>Hint 2</summary>

Then `kubectl -n ig10 describe ingress <name>`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig10 get ingress
echo checkout-v2 > /course/ig10/service.txt
```

The Ingress was called `misc`, which is why reading names is not enough and reading hosts is.

</details>
