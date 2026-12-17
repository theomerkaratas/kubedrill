Kubernetes has a built-in admission plugin for Pod security. You switch it on **per Namespace, with a label**:

```text
pod-security.kubernetes.io/<mode>: <level>
  mode   enforce (refuse)   warn (tell the user)   audit (log it)
  level  privileged   baseline   restricted
```

`baseline` blocks the obviously dangerous things, such as `privileged: true`.
