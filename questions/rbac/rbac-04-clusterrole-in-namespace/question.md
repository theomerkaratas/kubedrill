# A ClusterRole, but only here

Kubernetes ships a ClusterRole called `view`. Give ServiceAccount `bot` those permissions **only in Namespace `rb04`**. In `default` it must not be able to read anything.

<details>
<summary>Hint 1</summary>

Which kind of binding limits things to a Namespace?

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n rb04 create rolebinding NAME --clusterrole=view ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb04 create rolebinding bot-view --clusterrole=view --serviceaccount=rb04:bot
```

Same role, different binding, very different reach. A ClusterRoleBinding here would have opened every Namespace.

</details>
