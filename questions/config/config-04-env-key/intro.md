Sometimes the app expects a different variable name than the key has:

```text
env:
- name: THEME_COLOR          what the app wants
  valueFrom:
    configMapKeyRef:
      name: settings
      key: COLOR             what the ConfigMap has
```
