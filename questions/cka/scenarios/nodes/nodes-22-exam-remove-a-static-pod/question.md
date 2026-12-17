# Remove a static Pod

Pod `nx-ghost-cka-control-plane` in Namespace `default` reappears whenever someone deletes it. Remove it for good.

<details>
<summary>Hint</summary>

The suffix of the name is a clue.

</details>

<details>
<summary>Show solution</summary>

```bash
rm /etc/kubernetes/manifests/nx-ghost.yaml
for i in $(seq 25); do kubectl get pod nx-ghost-cka-control-plane >/dev/null 2>&1 || break; sleep 3; done
```

</details>
