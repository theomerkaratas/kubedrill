# Roll back a bad release

The last update of Deployment `cart` in Namespace `wx-cart` never became ready. Roll it back to the previous revision. Write the image that is running afterwards into `/course/workloads-27/image`.

<details>
<summary>Hint</summary>

`kubectl rollout history` and `kubectl rollout undo`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-cart rollout undo deploy cart
kubectl -n wx-cart rollout status deploy cart --timeout=120s
kubectl -n wx-cart get deploy cart -o jsonpath='{.spec.template.spec.containers[0].image}' > /course/workloads-27/image
```

</details>
