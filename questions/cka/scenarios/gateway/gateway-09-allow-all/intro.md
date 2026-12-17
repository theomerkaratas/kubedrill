By default only routes **from the Gateway's own Namespace** may attach to it. That is controlled per listener:

```text
allowedRoutes:
  namespaces:
    from: Same        default
    from: All         anyone
    from: Selector    Namespaces with certain labels
```
