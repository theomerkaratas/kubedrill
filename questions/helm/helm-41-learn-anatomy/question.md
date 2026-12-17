# What is inside a chart

There is a very small chart in `/course/h41/chart`. You can read all of it in a minute.

1. Read `values.yaml` and `templates/deployment.yaml`
2. **Before installing anything**, predict: if you install it as release `demo`, what will the Deployment be called? Check your guess with `helm template`
3. Write that Deployment name into `/course/h41/name.txt`
4. Install the chart as release `demo` in Namespace `h41`

<details>
<summary>Hint 1</summary>

Look at `metadata.name` in the Deployment template. Which part comes from the release name?

</details>

<details>
<summary>Hint 2</summary>

`helm template demo /course/h41/chart` renders locally and changes nothing.

</details>

<details>
<summary>Show solution</summary>

```bash
cat /course/h41/chart/values.yaml
cat /course/h41/chart/templates/deployment.yaml

# render only: nothing is sent to the cluster
helm template demo /course/h41/chart

echo demo-hello > /course/h41/name.txt
helm install demo /course/h41/chart -n h41
```

The template says `name: {{ .Release.Name }}-hello`, and the release name is `demo`, so the result is `demo-hello`.

The habit to keep: **`helm template` first, `helm install` second.** Whenever a chart confuses you, render it and read the output. It is just YAML.

</details>
