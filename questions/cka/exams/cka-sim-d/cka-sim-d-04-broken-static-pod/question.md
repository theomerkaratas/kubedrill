# A static Pod that is missing

A static Pod `audit-agent` should be running on the control plane node, in Namespace `default`. It was edited by hand yesterday and has not been healthy since.

Find its manifest and fix it. It should run image `busybox:1.36`.

<details>
<summary>Hint</summary>

Static Pod manifests live in `/etc/kubernetes/manifests`. The mirror Pod is named `audit-agent-<node>`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|busybox:1.36-doesnotexist|busybox:1.36|' /etc/kubernetes/manifests/audit-agent.yaml
for i in $(seq 40); do
  [ "$(kubectl get pod audit-agent-cka-control-plane -o jsonpath='{.status.containerStatuses[0].ready}' 2>/dev/null)" = true ] && break
  sleep 3
done
```

</details>
