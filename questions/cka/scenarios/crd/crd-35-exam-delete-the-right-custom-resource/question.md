# Delete the right custom resource

Namespace `kx-jobs` has several resources of kind `Probe42`. Delete exactly the ones labelled `state=orphaned`. Keep the rest, and keep the CRD.

<details>
<summary>Hint</summary>

Label selectors work with custom resources.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kx-jobs delete probe42s.lab.kubedrill.io -l state=orphaned
```

</details>
