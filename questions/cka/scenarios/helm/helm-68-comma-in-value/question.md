# A value with a comma in it

A small chart is in `/course/hz68/chart`. Install release `app` in Namespace `hz68` so that the value `message` is exactly `red,green,blue`.

<details>
<summary>Hint 1</summary>

Escape the commas with a backslash, inside single quotes.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install app /course/hz68/chart -n hz68 --set 'message=red\,green\,blue'
```

Once a value gets awkward to escape, a `-f` values file is the easier tool.

</details>
