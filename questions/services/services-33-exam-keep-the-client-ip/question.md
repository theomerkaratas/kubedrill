# Keep the client IP

Service `waf` in Namespace `dx-waf` is of type NodePort. The application behind it must see the **original client IP**. Change the Service accordingly.

<details>
<summary>Hint</summary>

`externalTrafficPolicy`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n dx-waf patch svc waf -p '{"spec":{"externalTrafficPolicy":"Local"}}'
```

</details>
