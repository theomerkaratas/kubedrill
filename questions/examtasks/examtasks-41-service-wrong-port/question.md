# Endpoints but no answer

Service `web` in Namespace `examtasks-41` has endpoints, but connections to it are refused. The application listens on port `80`. Fix the Service; it must keep port `8080`.

<details>
<summary>Hint</summary>

Compare `targetPort` with what the container listens on.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n examtasks-41 patch svc web --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
