# Give it a short name

CRD `certificaterules.c39.kubedrill.io` is tiresome to type. Add the short name `crl39` to it.

<details>
<summary>Hint</summary>

`kubectl patch crd` with a merge patch.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd certificaterules.c39.kubedrill.io --type=merge -p '{"spec":{"names":{"shortNames":["crl39"]}}}'
```

</details>
