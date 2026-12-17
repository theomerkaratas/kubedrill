A **strategic merge patch** is a partial copy of the object: just enough to say *where*, plus what to change.

The surprising part is lists. Kubernetes lists such as `containers` and `env` are merged **by name**:

```text
base                  patch                 result
containers:           containers:           containers:
- name: web     +     - name: web     =     - name: web        same name: merged
  env:                  env:                  env:
  - name: LANG          - name: TZ            - name: TZ       new name: added
    value: en             value: UTC            value: UTC
                                              - name: LANG     not mentioned: kept
                                                value: en
```

Same `name` means "go into this item". A new `name` means "add an item". What you don't mention is left alone.
