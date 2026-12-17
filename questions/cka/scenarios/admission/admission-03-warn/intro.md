Kubernetes has a built-in admission plugin for Pod security. You switch it on **per Namespace, with a label**:

```text
pod-security.kubernetes.io/<mode>: <level>
  mode   enforce (refuse)   warn (tell the user)   audit (log it)
  level  privileged   baseline   restricted
```

Turning on `enforce` in a busy Namespace can break deployments. `warn` lets you find out first.
