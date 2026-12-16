# Open a port on every node

Create a Service `web` of type `NodePort` in Namespace `sv02` for Deployment `web`: port `80`, node port exactly `30741`.

<details>
<summary>Hint 1</summary>

`kubectl create service nodeport --help` can set the node port. `kubectl expose` can not.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n sv02 create service nodeport web --tcp=80:80 --node-port=30741`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv02 create service nodeport web --tcp=80:80 --node-port=30741
```

`create service NAME` sets the selector to `app=NAME`, which happens to be exactly what this Deployment uses. Check the selector when you use it.

</details>
