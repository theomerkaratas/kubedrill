# Which Pods does it hit?

NetworkPolicy `strict` in `netpol-60` uses `matchExpressions`. Write the names of the Pods it applies to, one per line, into `/course/netpol/60/pods.txt`.

<details>
<summary>Hint</summary>

The same expression works with `kubectl get pods -l`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n netpol-60 get pods -l 'env in (prod,staging)' -o name | cut -d/ -f2 > /course/netpol/60/pods.txt
```

</details>
