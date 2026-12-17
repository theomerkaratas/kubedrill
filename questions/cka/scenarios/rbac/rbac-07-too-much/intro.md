RBAC has no "deny". You can't subtract a permission with another rule. **If someone has too much, you find the binding that gives it to them and remove it.**

```text
kubectl get clusterrolebindings -o wide     who is bound to what
```
