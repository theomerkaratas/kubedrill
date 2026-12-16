# Requests are timing out

In Namespace `np-orders`, Pod `web` must be able to call Pod `api`, which listens on port `8080`. There already is a NetworkPolicy `allow-web` for this, but every request times out:

```bash
kubectl -n np-orders exec web -- wget -qO- -T 2 http://$(kubectl -n np-orders get pod api -o jsonpath='{.status.podIP}'):8080
```

1. Fix NetworkPolicy `allow-web` so that `web` can reach `api`
2. No other Pod may get access to `api`
3. Do not change Pod labels and do not touch `default-deny-ingress`

<details>
<summary>Hint 1</summary>

Compare the selectors in the policy with `kubectl -n np-orders get pods --show-labels`.

</details>

<details>
<summary>Hint 2</summary>

There are two bugs. Once the policy selects the right Pod, look at which port it opens.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n np-orders get pods --show-labels
kubectl -n np-orders describe networkpolicy allow-web

# 1. podSelector: order-api -> orders-api    2. port: 80 -> 8080
kubectl -n np-orders patch networkpolicy allow-web --type=json -p '[
  {"op": "replace", "path": "/spec/podSelector/matchLabels/app", "value": "orders-api"},
  {"op": "replace", "path": "/spec/ingress/0/ports/0/port", "value": 8080}
]'
```

A selector which matches no Pods is not an error, so a typo fails silently. `kubectl edit` works just as well as the patch.

</details>
