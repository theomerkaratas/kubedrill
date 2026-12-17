# Who gave them that?

User `intern` can delete Secrets in Namespace `rb15`. Write the **name of the RoleBinding** responsible into `/course/rb15/binding.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n rb15 get rolebindings -o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb15 get rolebindings -o wide
echo temporary-fix > /course/rb15/binding.txt
```

"Temporary" bindings are the ones that are still there three years later.

</details>
