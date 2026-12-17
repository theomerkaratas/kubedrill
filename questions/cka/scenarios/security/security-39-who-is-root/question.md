# Find the privileged Pod

Exactly one Pod in `security-39` runs a privileged container. Write its name to `/course/security/39/pod.txt`.

<details>
<summary>Hint</summary>

Print name and `securityContext.privileged` for every Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n security-39 get pods -o jsonpath='{range .items[*]}{.metadata.name} {.spec.containers[0].securityContext.privileged}{"\n"}{end}' | awk '$2=="true"{print $1}' > /course/security/39/pod.txt
```

</details>
