# A port name with a typo

Service `cart` in `troubleshoot-52` has no usable endpoints although its Pod is ready and the selector is right. Fix the Service.

<details>
<summary>Hint</summary>

Compare `targetPort` with `ports[].name` in the Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-52 patch svc cart --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":"http"}]'
```

</details>
