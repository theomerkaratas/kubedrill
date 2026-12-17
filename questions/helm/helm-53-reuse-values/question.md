# Upgrade without losing values

Release `app` in Namespace `hx53` (chart `/course/hx53/chart`) was installed with `message=keep-me`. Upgrade it to `2` replicas (value `replicas`) **without losing the message**.

<details>
<summary>Hint 1</summary>

The flag is `--reuse-values`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/hx53/chart -n hx53 --reuse-values --set replicas=2
```

Without the flag the message would silently have gone back to `hello`.

</details>
