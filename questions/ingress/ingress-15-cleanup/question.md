# Two Ingresses, one hostname

Two Ingresses in Namespace `ig15` claim `docs.example.com`. Only the one that sends traffic to Service `docs-v2` should remain. Delete the other.

<details>
<summary>Hint 1</summary>

`kubectl -n ig15 describe ingress`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig15 delete ingress help
```

Check the backends before deleting. Here the harmless-looking name was the wrong one.

</details>
