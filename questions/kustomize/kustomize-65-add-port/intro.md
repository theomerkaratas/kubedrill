In a JSON patch, `/-` at the end of a path means **append to this list**:

```text
- op: add
  path: /spec/ports/-
  value: {name: x, port: 1234}
```
