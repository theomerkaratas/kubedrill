# Topology spread constraint

Deployment `edge` in Namespace `sx-web` must spread its Pods over nodes (`kubernetes.io/hostname`) with a maximum skew of `1`. If that is impossible, Pods must **still be scheduled**. Add the constraint for Pods labelled `app=edge`.

<details>
<summary>Hint</summary>

`whenUnsatisfiable` has two values.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sx-web patch deploy edge --type=json -p '[{"op":"add","path":"/spec/template/spec/topologySpreadConstraints","value":[{"maxSkew":1,"topologyKey":"kubernetes.io/hostname","whenUnsatisfiable":"ScheduleAnyway","labelSelector":{"matchLabels":{"app":"edge"}}}]}]'
```

</details>
