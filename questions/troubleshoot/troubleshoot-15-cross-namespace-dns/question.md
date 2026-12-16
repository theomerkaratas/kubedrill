# But the Service exists!

Deployment `shopfront` in Namespace `ts-web` becomes Ready once it can reach the URL in its environment variable `PRICES_URL`. It never does, although Service `prices` is up and running in Namespace `ts-api`.

Fix the Deployment. Do not create or move any Services.

<details>
<summary>Hint 1</summary>

Try it yourself: `kubectl -n ts-web exec deploy/shopfront -- nslookup prices`

</details>

<details>
<summary>Hint 2</summary>

A short Service name is resolved in the Namespace of the Pod asking. Other Namespaces need `<service>.<namespace>`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-web set env deployment/shopfront PRICES_URL=http://prices.ts-api
kubectl -n ts-web rollout status deployment/shopfront --timeout=150s
```

The full name is `prices.ts-api.svc.cluster.local`. The Pod's `/etc/resolv.conf` search list is why the shorter forms work.

</details>
