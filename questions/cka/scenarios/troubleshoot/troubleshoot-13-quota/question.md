# Where are the other two?

Deployment `bot` in Namespace `ts-chat` should run `4` replicas, but only `2` Pods exist. There are no Pending Pods.

Find out what is stopping the others. Management has approved exactly `4` Pods for this Namespace. Whatever restriction is in place must stay, adjusted to that number.

<details>
<summary>Hint 1</summary>

If a Pod was never created, its Events cannot tell you anything. Ask the object which tries to create it.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n ts-chat describe replicaset` shows `FailedCreate`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-chat describe replicaset | grep -A8 Events

kubectl -n ts-chat patch resourcequota team-quota -p '{"spec":{"hard":{"pods":"4"}}}'
# The ReplicaSet controller backs off between attempts. Recreating it makes it try now
kubectl -n ts-chat delete replicaset -l app=bot
kubectl -n ts-chat rollout status deployment/bot --timeout=150s
```

Quota is enforced when a Pod is created, so the error lands on the ReplicaSet. After raising it, the missing Pods can take a few minutes to appear by themselves. A `rollout restart` is a bad shortcut here: it needs room for extra Pods and gets stuck against the same quota.

</details>
