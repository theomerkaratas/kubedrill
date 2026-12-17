Between "only me" and "everyone" there is a label selector:

```text
allowedRoutes:
  namespaces:
    from: Selector
    selector:
      matchLabels:
        expose: "true"
```
