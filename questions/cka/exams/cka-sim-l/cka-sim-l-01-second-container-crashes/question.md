# Half a Pod is crashing

Pod `kiosk` in Namespace `l-kiosk` has two containers: `web` (nginx) and `logs`. The Pod keeps crashing.

Find the problem and fix it. The Pod must be running, and the website must answer on node port `31861`:

```
curl http://cka-control-plane:31861
```

<details>
<summary>Hint</summary>

`kubectl logs -c logs --previous`. The command of a running Pod cannot be edited: recreate it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n l-kiosk get pod kiosk -o yaml | sed 's|/var/log/nginx/acess.txt|/var/log/nginx/access.txt|g' | kubectl replace --force -f -
kubectl -n l-kiosk wait --for=condition=Ready pod/kiosk --timeout=180s
```

</details>
