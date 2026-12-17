# A ConfigMap from an env file

Create ConfigMap `app-env` in `config-36` from `/course/config/36/app.env`, so that **every line becomes its own key**.

<details>
<summary>Hint</summary>

`kubectl create configmap --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-36 create configmap app-env --from-env-file=/course/config/36/app.env
```

</details>
