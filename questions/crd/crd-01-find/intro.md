A **CustomResourceDefinition** teaches the API server a new kind of object. Afterwards `kubectl get` works for it like for Pods.

```text
kubectl get crd                              which types were added?
kubectl api-resources --api-group=<group>    kind, plural, namespaced?
```
