# An Ingress that leads nowhere

Pod `coral-pod` in Namespace `i-coral` serves HTTP on port `5000`. It should be reachable through Service `coral-svc` on port `5000`, and exposed by Ingress `coral-ing` for host `coral.kubedrill.localhost`. The Ingress was created from `/course/sim-i/7/ingress.yaml`.

It doesn't work. Troubleshoot and fix it, changing whatever objects are necessary. There is more than one mistake.

No ingress controller runs in this lab: the Ingress object is checked, and so is that the Service answers.

<details>
<summary>Hint</summary>

Follow the request: Ingress backend → Service → endpoints → Pod. `kubectl -n i-coral get endpoints` tells you half of it.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n i-coral"
$n patch svc coral-svc --type=json -p '[{"op":"replace","path":"/spec/selector","value":{"app":"coral"}},{"op":"replace","path":"/spec/ports/0/targetPort","value":5000}]'
$n patch ingress coral-ing --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service","value":{"name":"coral-svc","port":{"number":5000}}}]'
```

</details>
