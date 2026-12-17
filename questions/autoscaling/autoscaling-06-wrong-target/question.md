# The HPA that scales nothing

HPA `web` in Namespace `au06` has never scaled anything. Deployment `web` exists. Find the mistake and fix the HPA.

<details>
<summary>Hint 1</summary>

`kubectl -n au06 get hpa web -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au06 patch hpa web --type=merge -p '{"spec":{"scaleTargetRef":{"name":"web"}}}'
```

On a real cluster `kubectl describe hpa` would have said `FailedGetScale`.

</details>
