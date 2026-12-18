# A chart that does not render

The chart `/course/sc104/dependencies/6/hello` declares the dependency `cache`, but rendering it fails (`helm template web /course/sc104/dependencies/6/hello`). Fix the chart so that it renders, without changing `Chart.yaml`.

<details>
<summary>Hint</summary>

Read the error message of `helm template`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/dependencies/6/hello
helm dependency update
helm template web . | grep -c web-cache
```

</details>
