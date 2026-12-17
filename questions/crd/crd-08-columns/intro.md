By default `kubectl get` shows only NAME and AGE for a custom type. **Printer columns** fix that:

```text
versions:
- name: v1
  additionalPrinterColumns:
  - {name: Database, type: string, jsonPath: .spec.database}
```
