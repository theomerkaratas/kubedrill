# Extract data with kubectl

Namespace `ckad-jsonpath-report` has several Pods. Write to `/course/ckad/jsonpath-report/frontend.txt` the **names** of the Pods with the label `tier=frontend`, one per line. Write to `/course/ckad/jsonpath-report/images.txt` every image used by any Pod of the Namespace, each only **once**, sorted alphabetically, one per line.

<details>
<summary>Hint 1</summary>

`kubectl get pods -o jsonpath='{range .items[*]}{.spec.containers[*].image}{"\n"}{end}'` and the tools `tr`, `sort -u`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-jsonpath-report get pods -l tier=frontend -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}' > /course/ckad/jsonpath-report/frontend.txt
kubectl -n ckad-jsonpath-report get pods -o jsonpath='{range .items[*]}{.spec.containers[*].image}{"\n"}{end}' | tr ' ' '\n' | sort -u > /course/ckad/jsonpath-report/images.txt
```

</details>
