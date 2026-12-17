Kustomize does one thing: it **reads YAML, changes it, and prints YAML**.

```text
deployment.yaml ─┐
service.yaml    ─┼──▶  kustomization.yaml  ──▶  one stream of YAML
                 ┘     "take these files,
                        do this to them"

kubectl kustomize DIR     print it          (nothing happens)
kubectl apply -k  DIR     print it + apply  (things happen)
```

No templates, no `{{ }}`, no releases, no history. Your original files stay valid Kubernetes YAML and are never modified. If you remember one command, remember `kubectl kustomize`: it shows you the truth for free.
