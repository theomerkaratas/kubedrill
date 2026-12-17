# Make a workload the last to be evicted

Deployment `pricing` in Namespace `hard-qos` is among the first of our important workloads to be evicted under node pressure. Change it so that its Pods get QoS class `Guaranteed`.

**Constraints**
- Do **not** change any request value that is already set
- Do **not** remove a container

<details>
<summary>Hint</summary>

Look at both containers.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-qos patch deploy pricing -p '{"spec":{"template":{"spec":{"containers":[{"name":"main","resources":{"limits":{"cpu":"40m","memory":"48Mi"}}},{"name":"metrics","resources":{"requests":{"cpu":"10m","memory":"16Mi"},"limits":{"cpu":"10m","memory":"16Mi"}}}]}}}}'
kubectl -n hard-qos rollout status deploy pricing --timeout=180s
```

</details>
