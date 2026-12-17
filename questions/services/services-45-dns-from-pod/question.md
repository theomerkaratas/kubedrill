# Test DNS from inside

Using Pod `dig` in `services-45`, resolve Service `target` and write its ClusterIP to `/course/services/45/ip.txt`.

<details>
<summary>Hint</summary>

`kubectl exec dig -- nslookup target`, and compare with `kubectl get svc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-45 get svc target -o jsonpath='{.spec.clusterIP}' > /course/services/45/ip.txt
kubectl -n services-45 exec dig -- nslookup target.services-45.svc.cluster.local >/dev/null
```

</details>
