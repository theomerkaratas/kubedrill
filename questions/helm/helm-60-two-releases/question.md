# One chart, two releases

A small chart is in `/course/hz60/chart`. Install it **twice** in Namespace `hz60`: release `blue` with message `blue`, and release `green` with message `green`.

<details>
<summary>Hint 1</summary>

Two `helm install` commands with different names.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install blue /course/hz60/chart -n hz60 --set message=blue
helm install green /course/hz60/chart -n hz60 --set message=green
```

You now have `blue-hello` and `green-hello`, and can upgrade or remove each on its own.

</details>
