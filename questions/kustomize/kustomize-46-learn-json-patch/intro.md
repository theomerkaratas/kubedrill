The other kind of patch doesn't look like YAML of the object. It is a list of instructions: **operation, path, value**.

```text
spec:                      path to each field
  replicas: 1              /spec/replicas
  template:
    spec:
      containers:
      - name: web          /spec/template/spec/containers/0/name
        image: nginx       /spec/template/spec/containers/0/image
                                                        └─ lists count from 0

- op: replace      (or add, remove)
  path: /spec/replicas
  value: 2
```

Rule of thumb: **adding or merging things**, use a strategic merge patch. **Changing or removing one precise field**, use a JSON patch.
