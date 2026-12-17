# Enforce the restricted standard

Namespace `hx-psa` must **reject** Pods that violate the `restricted` Pod Security Standard. Configure the Namespace.

<details>
<summary>Hint</summary>

A label on the Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace hx-psa pod-security.kubernetes.io/enforce=restricted
```

</details>
