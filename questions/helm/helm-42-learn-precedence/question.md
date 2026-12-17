# Which value wins?

In `/course/h42` there are two values files:

- `team.yaml` sets `replicas: 2` and `message: from-team`
- `prod.yaml` sets `replicas: 3`

Install the chart in `/course/h42/chart` as release `order` in Namespace `h42`, using **both files and no `--set`**, so that the result is:

- `3` replicas
- message `from-team`

Think about the order of the two `-f` flags before you press Enter. Try `helm template` with both orders and compare.

<details>
<summary>Hint 1</summary>

Both files set `replicas`. You want the value from `prod.yaml` to win.

</details>

<details>
<summary>Hint 2</summary>

The file that should win goes last.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/h42
helm template order ./chart -f prod.yaml -f team.yaml | grep -E 'replicas|message'   # 2: wrong
helm template order ./chart -f team.yaml -f prod.yaml | grep -E 'replicas|message'   # 3: right

helm install order ./chart -n h42 -f team.yaml -f prod.yaml
```

`prod.yaml` comes last, so its `replicas: 3` overwrites the 2. It says nothing about `message`, so that key is left as `team.yaml` set it.

Read a command left to right as "start with this, then paint this on top".

</details>
