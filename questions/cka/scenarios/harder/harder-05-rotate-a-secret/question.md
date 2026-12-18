# Rotate a password without downtime

Deployment `app` in Namespace `harder-05` has 3 Pods, which read the database password from Secret `db-pass` (key `password`) into the environment variable `DB_PASS`.

Change the password in the Secret to `n3w-p4ss` and make **every** Pod use it. While this happens, there must never be fewer than 3 ready Pods: the update may add a Pod, but not take one away first.

**Constraints**
- Do **not** delete or recreate the Deployment

<details>
<summary>Hint</summary>

Environment variables are read when a container starts. How a Deployment replaces its Pods is set in its strategy.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n harder-05"
$n patch deployment app -p '{"spec":{"strategy":{"type":"RollingUpdate","rollingUpdate":{"maxUnavailable":0,"maxSurge":1}}}}'
$n create secret generic db-pass --from-literal=password=n3w-p4ss --dry-run=client -o yaml | $n apply -f -
$n rollout restart deployment app
$n rollout status deployment app --timeout=180s
```

</details>
