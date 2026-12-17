# Deploy into a restricted Namespace

Deployment `ledger-sync` in Namespace `banking` has no Pods. The Namespace enforces the `restricted` Pod Security Standard.

Get the Pod running.

**Constraints**
- Do **not** change the labels of Namespace `banking`
- Do **not** change the image or the command

<details>
<summary>Hint</summary>

The events of the ReplicaSet list the four things that are missing. User `1000` is fine for this image.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n banking patch deploy ledger-sync -p '{"spec":{"template":{"spec":{"securityContext":{"runAsNonRoot":true,"runAsUser":1000,"seccompProfile":{"type":"RuntimeDefault"}},"containers":[{"name":"main","securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]}}}]}}}}'
```

</details>
