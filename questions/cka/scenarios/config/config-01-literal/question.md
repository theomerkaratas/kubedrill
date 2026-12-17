# Create a ConfigMap

Create a ConfigMap `settings` in Namespace `cf01` with `COLOR=blue` and `MODE=dark`.

<details>
<summary>Hint 1</summary>

`kubectl create configmap --help`

</details>

<details>
<summary>Hint 2</summary>

`--from-literal` can be repeated.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf01 create configmap settings --from-literal=COLOR=blue --from-literal=MODE=dark
```

Imperative commands are much faster than YAML for this, which matters in the exam.

</details>
