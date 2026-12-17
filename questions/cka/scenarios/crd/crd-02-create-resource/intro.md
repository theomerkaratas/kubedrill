Once the CRD exists, a custom resource is just YAML:

```text
apiVersion: <group>/<version>
kind: <Kind>
metadata: ...
spec:      <whatever the CRD's schema allows>
```
