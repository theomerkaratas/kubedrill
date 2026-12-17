# More CPU, same Pod

Pod `app` in Namespace `au07` requests `50m` CPU (limit `100m`). Raise it to a request of `100m` and a limit of `200m`, **without recreating the Pod**.

<details>
<summary>Hint 1</summary>

You need `--subresource resize`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au07 patch pod app --subresource resize -p '{"spec":{"containers":[{"name":"app","resources":{"requests":{"cpu":"100m"},"limits":{"cpu":"200m"}}}]}}'
```

RESTARTS is still 0 and the age of the Pod did not change.

</details>
