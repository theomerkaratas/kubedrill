# The Pod that comes back

Pod `nd02-ghost-cka-control-plane` in Namespace `default` comes back every time somebody deletes it. Get rid of it for good.

<details>
<summary>Hint 1</summary>

Find its file in the static Pod directory.

</details>

<details>
<summary>Show solution</summary>

```bash
rm /etc/kubernetes/manifests/nd02-ghost.yaml
for i in $(seq 60); do [ -z "$(kubectl get pod nd02-ghost-cka-control-plane --ignore-not-found -o name)" ] && break; sleep 2; done
```

The source of truth of a static Pod is the file.

</details>
