# Expose on another port

Expose Deployment `web` in `services-36` as Service `web-int` on port `9090`, forwarding to the container port `80`.

<details>
<summary>Hint</summary>

`kubectl expose --port --target-port`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-36 expose deploy web --name=web-int --port=9090 --target-port=80
```

</details>
