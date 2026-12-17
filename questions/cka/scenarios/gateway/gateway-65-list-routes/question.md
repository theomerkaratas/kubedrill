# Which routes use this Gateway?

Write the names of the HTTPRoutes in `gateway-65` that are attached to Gateway `blue-gw`, one per line, to `/course/gateway/65/routes.txt`.

<details>
<summary>Hint</summary>

Look at `spec.parentRefs` of each route.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gateway-65 get httproutes.gateway.networking.k8s.io -o jsonpath='{range .items[*]}{.metadata.name} {.spec.parentRefs[0].name}{"\n"}{end}' | awk '$2=="blue-gw"{print $1}' > /course/gateway/65/routes.txt
```

</details>
