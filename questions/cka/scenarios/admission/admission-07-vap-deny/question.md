# The policy does not stop anything

Policy `ad07-team-label` is bound to Namespace `ad07`, but people keep creating ConfigMaps without a team label: it only warns. Make it **deny** them.

<details>
<summary>Hint 1</summary>

Look at `validationActions` on the binding.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch validatingadmissionpolicybinding ad07-team-label --type=merge -p '{"spec":{"validationActions":["Deny"]}}'
sleep 8
```

The action belongs to the binding, so the same policy can warn in one Namespace and deny in another.

</details>
