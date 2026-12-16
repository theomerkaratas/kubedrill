# Decommission a node

Worker node `node01` is going back to the leasing company. It is currently part of the cluster and runs Pods of Deployment `report` in Namespace `k8s-maint`.

1. Move all workloads off `node01` safely
2. Remove `node01` from the cluster
3. Undo what kubeadm did on the machine itself (`ssh node01`)
4. All replicas of Deployment `report` must be available on other nodes at the end

<details>
<summary>Hint 1</summary>

There are three separate steps: get the Pods off the node, remove the Node object, clean up the machine. Do them in that order.

</details>

<details>
<summary>Hint 2</summary>

`kubectl drain` (it will complain about DaemonSets and `emptyDir` and tell you which flags it wants), `kubectl delete node`, and on the machine `kubeadm reset`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get nodes
kubectl -n k8s-maint get pods -o wide

kubectl drain node01 --ignore-daemonsets --delete-emptydir-data --timeout=180s
kubectl delete node node01

ssh node01
kubeadm reset -f
exit

kubectl get nodes
kubectl -n k8s-maint rollout status deployment/report --timeout=120s
```

The order matters. `drain` cordons the node and evicts its Pods, `delete node` removes the object from the API, and `kubeadm reset` cleans up the machine. DaemonSet Pods can't be drained away, hence `--ignore-daemonsets`, and Pods with an `emptyDir` volume need `--delete-emptydir-data`.

</details>
