# A Pod that nobody schedules

On the separate cluster on `kube-new` (`ssh kube-new`, kubeconfig `/etc/kubernetes/admin.conf`), Pod `ferry-worker` in the `default` Namespace should have been placed by the Kubernetes scheduler long ago, but it is stuck in `Pending`.

Find the problem and fix it, so that the Pod is `Running`. Don't set `nodeName` yourself.

<details>
<summary>Hint</summary>

A Pending Pod without any events has usually not been looked at by anyone. Check the scheduler Pod and `crictl logs`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i 's|scheduIer.conf|scheduler.conf|g' /etc/kubernetes/manifests/kube-scheduler.yaml"
for i in $(seq 60); do
  [ "$(ssh kube-new "kubectl --kubeconfig /etc/kubernetes/admin.conf get pod ferry-worker -o jsonpath='{.status.phase}'")" = Running ] && break
  sleep 4
done
```

</details>
