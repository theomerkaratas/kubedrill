Helm does not create Namespaces unless you ask:

```text
helm install app ./chart -n new-ns --create-namespace
```
