# Switch traffic from blue to green

In Namespace `ckad-blue-green` the Deployments `web-blue` (current) and `web-green` (new version) are running. Service `web` sends traffic to the blue Pods.

Make Service `web` send traffic to the green Pods only. Do not touch the Deployments.

<details>
<summary>Hint 1</summary>

Look at the labels of the Pods: `kubectl -n ckad-blue-green get pods --show-labels`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-blue-green patch service web -p '{"spec":{"selector":{"app":"web","version":"green"}}}'
```

Verify with `kubectl -n ckad-blue-green get endpoints web`: the IPs are those of the green Pods.

</details>
