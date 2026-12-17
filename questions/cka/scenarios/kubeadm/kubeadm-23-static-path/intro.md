The control plane components are static Pods: files that the kubelet runs by itself. Which directory it watches is a kubelet setting:

```text
/var/lib/kubelet/config.yaml  ──▶  staticPodPath
```
