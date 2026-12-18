# Repair a Service without endpoints

Service `blog` in Namespace `ckad-fix-service` should reach the Pods of Deployment `blog`, but the page cannot be loaded (`wget -qO- blog` from another Pod fails). Fix the **Service**. Do not change the Deployment.

<details>
<summary>Hint 1</summary>

Compare `kubectl -n ckad-fix-service get pods --show-labels` and `kubectl -n ckad-fix-service get endpoints blog` with the Service. nginx listens on port 80.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-fix-service patch service blog --type=json -p '[
  {"op":"replace","path":"/spec/selector/app","value":"blog"},
  {"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

Two mistakes: the selector had a typo (`blogs`), so there were no endpoints, and `targetPort` pointed to 8080 instead of 80.

</details>
