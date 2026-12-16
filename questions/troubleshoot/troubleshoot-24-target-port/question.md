# The Service refuses connections

Service `web` in Namespace `ts24` has endpoints, but every connection to it is refused. nginx listens on port `80`. Fix the Service.

<details>
<summary>Hint 1</summary>

`kubectl -n ts24 describe service web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts24 patch service web --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

Endpoints only prove that the selector matches. Nobody checks that the port is right.

</details>
