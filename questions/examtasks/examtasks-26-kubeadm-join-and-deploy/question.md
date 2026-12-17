# Join a node and put an app on it

A new machine `node01` has containerd, kubeadm and kubelet installed. Reach it with `ssh node01`.

1. Join it to the cluster as a worker
2. When it is `Ready`, label it `disk=fast`
3. Create Namespace `team-draco` and in it a Deployment `scanner` (`nginx:1.27-alpine`, 2 replicas) whose Pods can only run on nodes with that label

<details>
<summary>Hint</summary>

`kubeadm token create --print-join-command`. The selector goes into `spec.template.spec.nodeSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
cmd=$(kubeadm token create --print-join-command)
ssh node01 "$cmd"
for i in $(seq 60); do kubectl get node node01 2>/dev/null | grep -q ' Ready ' && break; sleep 3; done
kubectl label node node01 disk=fast --overwrite
kubectl create namespace team-draco
kubectl -n team-draco create deployment scanner --image=nginx:1.27-alpine --replicas=2 --dry-run=client -o yaml \
  | sed 's|    spec:|    spec:\n      nodeSelector: {disk: fast}|' | kubectl apply -f -
kubectl -n team-draco rollout status deployment scanner --timeout=240s
```

</details>
