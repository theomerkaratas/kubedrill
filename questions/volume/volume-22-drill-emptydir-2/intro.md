A volume is declared once for the Pod and mounted in the container.

```text
volumes:
- name: x
  emptyDir: {}
containers:
- volumeMounts:
  - {name: x, mountPath: /path}
```
