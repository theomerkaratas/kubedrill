# Make it pass

Namespace `admission-39` enforces `baseline`. `/course/admission/39/pod.yaml` is rejected there. Fix the file and create the Pod.

<details>
<summary>Hint</summary>

Try to apply it and read the error.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i '/hostPID: true/d' /course/admission/39/pod.yaml
kubectl apply -f /course/admission/39/pod.yaml
```

</details>
