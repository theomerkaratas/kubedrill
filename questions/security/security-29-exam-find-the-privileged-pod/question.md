# Find the privileged Pod

One of the Pods in Namespace `hx-priv` runs a **privileged** container. Write its name to `/course/security-29/pod` and delete it. Leave the other Pods running.

<details>
<summary>Hint</summary>

jsonpath or `-o custom-columns` over `securityContext.privileged`.

</details>

<details>
<summary>Show solution</summary>

```bash
p=$(kubectl -n hx-priv get pods -o jsonpath='{range .items[?(@.spec.containers[0].securityContext.privileged==true)]}{.metadata.name}{end}')
echo $p > /course/security-29/pod
kubectl -n hx-priv delete pod $p
```

</details>
