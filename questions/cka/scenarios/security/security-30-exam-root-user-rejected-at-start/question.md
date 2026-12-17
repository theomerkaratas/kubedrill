# Root user rejected at start

Pod `calc` in Namespace `hx-root` doesn't start. It must keep `runAsNonRoot: true`. Make it run as user `10001`. You may recreate the Pod.

<details>
<summary>Hint</summary>

`kubectl describe pod calc`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hx-root get pod calc -o yaml | sed 's/runAsNonRoot: true/runAsNonRoot: true\n    runAsUser: 10001/' > /course/security-30/pod.yaml
kubectl replace --force -f /course/security-30/pod.yaml
```

</details>
