# Init:0/1

Deployment `crm` in Namespace `ts-crm` never gets past `Init:0/1`. Its database, Deployment `database`, is running.

1. Find out what the Pod is waiting for
2. Provide it, so that `crm` starts. The database serves on port `80`. Do not change either Deployment

<details>
<summary>Hint 1</summary>

Init containers have logs too: `kubectl -n ts-crm logs deployment/crm -c wait-for-db`

</details>

<details>
<summary>Hint 2</summary>

The init container waits for a DNS name. Which Kubernetes object gives Pods a DNS name?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-crm logs deployment/crm -c wait-for-db --tail=5 || true

kubectl -n ts-crm expose deployment database --name=crm-db --port=80
kubectl -n ts-crm rollout status deployment/crm --timeout=150s
```

Init containers run one after another and must all succeed before the app containers start.

</details>
