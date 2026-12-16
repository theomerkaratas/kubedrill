# What did Helm actually create?

Save the manifest of the installed release `app` in Namespace `hx55` to `/course/hx55/manifest.yaml`.

<details>
<summary>Hint 1</summary>

`helm get manifest`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get manifest app -n hx55 > /course/hx55/manifest.yaml
```

The output is plain YAML with all templates already filled in.

</details>
