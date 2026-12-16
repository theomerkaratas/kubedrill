Events are either `Normal` or `Warning`, and `type` is a field you can select on:

```text
kubectl get events --field-selector type=Warning
```
