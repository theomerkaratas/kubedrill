The same trap as in NetworkPolicies, decided by one dash:

```text
matches:                          matches:
- path: {value: /admin}           - path: {value: /admin}
  headers: [...]                  - headers: [...]
                                  ▲
path AND header                   path OR header
```

Fields inside **one item** are AND. **Separate items** are OR.
