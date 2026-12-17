# A limit nobody wrote

Pod `plain` in `admission-40` has a CPU limit, although its manifest never set one. Write the **name of the object** that added it to `/course/admission/40/source.txt`.

<details>
<summary>Hint</summary>

`kubectl get limitrange`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n admission-40 get limitrange -o jsonpath='{.items[0].metadata.name}' > /course/admission/40/source.txt
```

</details>
