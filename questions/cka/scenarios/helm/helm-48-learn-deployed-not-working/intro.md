`STATUS: deployed` means one thing only: **Kubernetes accepted the YAML.**

```text
helm install ──▶ API server: "valid YAML, stored"  ──▶  STATUS: deployed
                                   │
                                   ▼  later, not Helm's business
                        kubelet tries to pull the image
                                   │
                                   ▼
                           ImagePullBackOff
```

If you want Helm to wait until the Pods are actually ready, and to report a failure if they never are, add `--wait --timeout 120s`.

So there are two different questions: `helm status` answers "was it applied?", `kubectl get pods` answers "does it run?".
