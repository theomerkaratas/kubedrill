# The shop is down

Customers report that `http://shop.hard-webshop` is unreachable. It should serve the nginx page of Deployment `shop` on port `80`.

Make it work from inside the cluster. Pod `client` in the same Namespace is there for testing.

**Constraints**
- Do **not** modify or recreate Deployment `shop`
- Service `shop` must keep its name and port `80`

<details>
<summary>Hint</summary>

There is more than one thing wrong with the Service.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-webshop patch svc shop --type=json -p '[{"op":"replace","path":"/spec/selector","value":{"app":"shop"}},{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
