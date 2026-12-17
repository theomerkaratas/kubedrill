# A clock that crashes

Pod `time-keeper` in Namespace `k-clock` is meant to append the current date and time to `/data/time.log` at a configured interval. Instead it crashes continuously.

Find the cause and fix it, so that the Pod is running and keeps doing its job.

<details>
<summary>Hint</summary>

`kubectl logs --previous`. Where does the interval come from?

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n k-clock"
$n patch configmap clock-config -p '{"data":{"interval":"5"}}'
$n get pod time-keeper -o yaml | $n replace --force -f -
$n wait --for=condition=Ready pod/time-keeper --timeout=180s
```

</details>
