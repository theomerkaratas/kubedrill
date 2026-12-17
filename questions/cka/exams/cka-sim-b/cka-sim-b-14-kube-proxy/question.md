# kube-proxy and iptables

Confirm that kube-proxy is doing its job. In Namespace `project-raven`:

1. Create a Pod `raven-web` with image `nginx:1-alpine`
2. Create a ClusterIP Service `raven-svc` which exposes the Pod on port `4100` with target port `80`
3. Write the iptables rules of this node which belong to Service `raven-svc` into `/course/sim-b/14/iptables.txt`
4. Delete the Service, and confirm that its rules are gone

<details>
<summary>Hint</summary>

kube-proxy puts `namespace/service` into the comment of every rule. kube-proxy may need a few seconds.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-raven run raven-web --image=nginx:1-alpine
kubectl -n project-raven expose pod raven-web --name raven-svc --port 4100 --target-port 80
kubectl -n project-raven wait --for=condition=Ready pod/raven-web --timeout=180s
for i in $(seq 20); do iptables-save | grep -q 'project-raven/raven-svc' && break; sleep 2; done
iptables-save | grep 'project-raven/raven-svc' > /course/sim-b/14/iptables.txt
kubectl -n project-raven delete service raven-svc
```

</details>
