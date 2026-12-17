# Change a static Pod

Static Pod `nd04-tool` runs image `busybox:1.36`. Change it to `busybox:1.37`.

<details>
<summary>Hint 1</summary>

Edit `/etc/kubernetes/manifests/nd04-tool.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|busybox:1.36|busybox:1.37|' /etc/kubernetes/manifests/nd04-tool.yaml
for i in $(seq 90); do [ "$(kubectl get pod nd04-tool-cka-control-plane -o jsonpath='{.spec.containers[0].image}' 2>/dev/null)" = busybox:1.37 ] && break; sleep 2; done
```

It takes a few seconds, because the kubelet re-reads the directory periodically.

</details>
