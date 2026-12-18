# Every connection is refused

Service `docs` in Namespace `tx-docs` has endpoints, but every connection is refused. The Pods run nginx on its default port. Fix the Service.

<details>
<summary>Hint</summary>

Compare `targetPort` with the port the container listens on.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-docs patch svc docs --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
