# A static Pod on the worker

Create a static Pod `nginx-guardian` with image `nginx:1.27-alpine` in Namespace `default`, **on the worker node**. It must be restarted automatically if it fails.

Reach the node with `ssh worker01` (its name in the cluster is `cka-worker`). The kubelet there reads static Pods from `/etc/kubernetes/manifests`.

<details>
<summary>Hint</summary>

`kubectl run ... --dry-run=client -o yaml` on the control plane gives you the manifest. The mirror Pod will be called `nginx-guardian-cka-worker`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl run nginx-guardian --image=nginx:1.27-alpine --dry-run=client -o yaml | ssh worker01 'cat > /etc/kubernetes/manifests/nginx-guardian.yaml'
for i in $(seq 60); do
  [ "$(kubectl get pod nginx-guardian-cka-worker -o jsonpath='{.status.phase}' 2>/dev/null)" = Running ] && break
  sleep 3
done
```

</details>
