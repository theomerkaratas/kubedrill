A **static Pod** is a manifest file in a directory that the kubelet watches. The kubelet runs it by itself and shows it in the API as `<name>-<node name>`.

```text
/etc/kubernetes/manifests/web.yaml  ──▶  Pod web-cka-control-plane
```
