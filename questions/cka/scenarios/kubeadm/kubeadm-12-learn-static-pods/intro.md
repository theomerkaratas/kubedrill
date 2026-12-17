Normally a Pod is born like this:

```text
kubectl ──▶ API server ──▶ scheduler picks a node ──▶ kubelet starts it
```

A **static Pod** skips all of that:

```text
file in /etc/kubernetes/manifests/ ──▶ kubelet starts it
                                         │
                                         └─▶ shows a read-only "mirror Pod"
                                             in the API, named <pod>-<node>
```

Consequences: deleting it with kubectl does nothing lasting, because the file is still there. To stop it, **move the file away**. To restart the API server, the scheduler or etcd, you do exactly that with their files.
