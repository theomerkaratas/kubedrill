# Pick the least permissive NetworkPolicy

Namespace `d-shop` denies all incoming traffic by default. The Pods labelled `app=frontend` must be able to reach the Pods labelled `app=backend` on TCP port `8080`. Nothing else should be opened.

Three proposals are in `/course/sim-d/14/`: `policy-1.yaml`, `policy-2.yaml`, `policy-3.yaml`. Apply **only** the one that allows this with the least extra access. Don't edit the files and don't remove the default deny.

<details>
<summary>Hint</summary>

Read the selectors and the ports of each one. An empty selector means everything.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f /course/sim-d/14/policy-2.yaml
```

</details>
