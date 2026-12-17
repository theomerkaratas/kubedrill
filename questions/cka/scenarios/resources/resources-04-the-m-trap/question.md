# The lowercase m trap

Deployment `search` in Namespace `catalog` has never started. Someone typed its resources with the wrong units.

It was meant to have:

- request: **half a core**, **128 mebibytes**
- limit: **one core**, **256 mebibytes**

Fix the Deployment so its Pod runs with exactly these values.

<details>
<summary>Hint</summary>

`kubectl -n catalog get pods` and `describe` show the symptom. `kubectl set resources` or `kubectl edit` fixes it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n catalog set resources deployment search --requests=cpu=500m,memory=128Mi --limits=cpu=1,memory=256Mi
kubectl -n catalog rollout status deployment search --timeout=120s
```

</details>
