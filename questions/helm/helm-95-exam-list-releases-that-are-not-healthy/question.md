# List releases that are not healthy

One of the Helm releases in Namespace `hx-ops` is in a failed state. Write its name into `/course/helm-95/failed`, then uninstall it. Leave the healthy releases in place.

<details>
<summary>Hint</summary>

`helm list` has filters for the state.

</details>

<details>
<summary>Show solution</summary>

```bash
name=$(helm list -n hx-ops --failed -q)
echo $name > /course/helm-95/failed
helm uninstall $name -n hx-ops
```

</details>
