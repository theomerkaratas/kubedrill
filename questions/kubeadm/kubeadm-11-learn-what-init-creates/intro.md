`kubeadm init` feels like magic. It is mostly **writing files into `/etc/kubernetes/`**.

```text
/etc/kubernetes/
├── pki/            1. certificates, so components can trust each other
├── *.conf          2. kubeconfigs, so components can log in to the API
└── manifests/      3. Pod definitions for the control plane itself

kubelet watches manifests/  ──▶  starts whatever it finds there
```

Step 3 is the clever one. The control plane **runs as Pods**, but there is no API server yet to create Pods with. So kubeadm drops the YAML into a folder, and the kubelet starts it straight from disk. These are called **static Pods**.

Once you know these three folders, most kubeadm troubleshooting becomes "open the right file".
