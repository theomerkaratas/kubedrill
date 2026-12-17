# Two apps behind one host

Create Ingress `apps` in `ingress-38` for host `apps.kubedrill.local`: `/cart` goes to Service `cart` and `/search` goes to Service `search`, both port `80`, pathType `Prefix`. Only the object is checked.

<details>
<summary>Hint</summary>

Two `--rule` flags with the same host are merged.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-38 create ingress apps --rule='apps.kubedrill.local/cart*=cart:80' --rule='apps.kubedrill.local/search*=search:80'
```

</details>
