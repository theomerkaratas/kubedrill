# A worker that is NotReady

Node `cka-worker` has been `NotReady` since the last maintenance. Reach it with `ssh cka-worker` and make it `Ready` again.

**Constraints**
- Do **not** delete the node or join it again

<details>
<summary>Hint</summary>

`journalctl -u kubelet` tells what the kubelet complains about. There is more than one problem, and the second one only shows once the first is fixed.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh cka-worker 'sed -i "s#ca.crtt#ca.crt#" /var/lib/kubelet/config.yaml; systemctl restart kubelet; sleep 3'
ssh cka-worker 'journalctl -u kubelet --no-pager -n 3 | tail -n 3' || true
ssh cka-worker 'sed -i "s#^cgroupDriver: cgroupfs#cgroupDriver: systemd#" /var/lib/kubelet/config.yaml; systemctl restart kubelet'
kubectl wait --for=condition=Ready node/cka-worker --timeout=120s
```

</details>
