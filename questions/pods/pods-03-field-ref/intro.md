The **downward API** hands a Pod facts about itself:

```text
env:
- name: NODE
  valueFrom:
    fieldRef:
      fieldPath: spec.nodeName
```
