```text
filters:
- type: RequestHeaderModifier
  requestHeaderModifier:
    add:     [{name: x-from, value: gateway}]
    set:     ...   overwrite
    remove:  ...   delete
```
