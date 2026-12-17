# kube-proxy and iptables

Confirm that kube-proxy is doing its job. In Namespace `project-swift`:

1. Create a Pod `swift-web` with image `nginx:1-alpine`
2. Create a ClusterIP Service `swift-svc` which exposes the Pod on port `5050` with target port `80`
3. Write the iptables rules of this node which belong to Service `swift-svc` into `/course/sim-c/8/iptables.txt`
4. Delete the Service, and confirm that its rules are gone

<details>
<summary>Hint</summary>

kube-proxy puts `namespace/service` into the comment of every rule. kube-proxy may need a few seconds.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-swift run swift-web --image=nginx:1-alpine
kubectl -n project-swift expose pod swift-web --name swift-svc --port 5050 --target-port 80
kubectl -n project-swift wait --for=condition=Ready pod/swift-web --timeout=180s
for i in $(seq 20); do iptables-save | grep -q 'project-swift/swift-svc' && break; sleep 2; done
iptables-save | grep 'project-swift/swift-svc' > /course/sim-c/8/iptables.txt
kubectl -n project-swift delete service swift-svc
```

</details>
