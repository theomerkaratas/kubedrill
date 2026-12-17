# Route attached to the wrong listener

HTTPRoute `docs` in Namespace `gx-docs` never gets traffic. It should attach to the HTTP listener of Gateway `edge` in the same Namespace. Find the mistake and fix the **route**.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

Compare `parentRefs[].sectionName` with the listener names of the Gateway.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gx-docs patch httproutes.gateway.networking.k8s.io docs --type=json -p '[{"op":"replace","path":"/spec/parentRefs/0/sectionName","value":"web"}]'
```

</details>
