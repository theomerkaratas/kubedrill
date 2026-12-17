# Schedule a Pod while the scheduler is down

This task has its own cluster with two nodes: the control plane `kube-sched` and the worker `kube-sched-worker`. Log in with `ssh kube-sched`; `kubectl` is ready to use there.

Work in Namespace `j-manual` of that cluster:

1. Temporarily stop the `kube-scheduler`
2. Create Pod `onyx-pod` with image `redis:7-alpine` and get it running on `kube-sched`. It must be a regular Pod (not a static one), **without tolerations for the control plane taint**, and you must not remove the taint
3. Start the `kube-scheduler` again
4. Create Pod `ember-pod` with image `redis:7-alpine`, and verify that it runs on `kube-sched-worker`

<details>
<summary>Hint</summary>

The scheduler is a static Pod: move its manifest out of `/etc/kubernetes/manifests` and back. `spec.nodeName` places a Pod without any scheduler.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-sched 'mv /etc/kubernetes/manifests/kube-scheduler.yaml /root/kube-scheduler.yaml
kubectl -n j-manual run onyx-pod --image=redis:7-alpine --overrides="{\"spec\":{\"nodeName\":\"kube-sched\"}}"
kubectl -n j-manual wait --for=condition=Ready pod/onyx-pod --timeout=240s
mv /root/kube-scheduler.yaml /etc/kubernetes/manifests/kube-scheduler.yaml
kubectl -n j-manual run ember-pod --image=redis:7-alpine
kubectl -n j-manual wait --for=condition=Ready pod/ember-pod --timeout=240s'
```

</details>
