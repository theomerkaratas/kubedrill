# Which hosts are served?

Write all hostnames served by the Ingresses in `ingress-44`, one per line, to `/course/ingress/44/hosts.txt`.

<details>
<summary>Hint</summary>

`kubectl get ingress -o jsonpath='{.items[*].spec.rules[*].host}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-44 get ingress -o jsonpath='{.items[*].spec.rules[*].host}' | tr ' ' '\n' > /course/ingress/44/hosts.txt
```

</details>
