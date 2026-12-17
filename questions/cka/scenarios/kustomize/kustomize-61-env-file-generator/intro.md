```text
configMapGenerator:
- name: settings
  envs: [app.env]                  each line becomes a key
  options:
    disableNameSuffixHash: true    no random suffix on the name
```
