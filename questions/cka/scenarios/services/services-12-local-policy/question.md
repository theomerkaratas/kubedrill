# Keep the client IP

NodePort Service `web` in Namespace `sv12` fronts an app that must see the real client IP. Change the Service accordingly.

<details>
<summary>Hint 1</summary>

One field in the spec.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv12 patch service web -p '{"spec":{"externalTrafficPolicy":"Local"}}'
```

The price: a node without a Pod of this app will not answer on the node port.

</details>
