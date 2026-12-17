# Who serves this host

A customer reports problems with `pay.example.com`. Find the Ingress that serves this host, and write `<namespace>/<service>` of its backend into `/course/ingress-34/backend`.

<details>
<summary>Hint</summary>

`kubectl get ingress -A`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get ingress -A
echo ix-b/payments-v2 > /course/ingress-34/backend
```

</details>
