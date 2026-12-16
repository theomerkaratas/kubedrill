A **sidecar** runs next to the app for the Pod's whole life. Kubernetes has a proper way to declare one: an init container with `restartPolicy: Always`.

```text
initContainers:
- name: logger
  restartPolicy: Always    ◀── this one line makes it a sidecar:
                               starts first, then KEEPS running
```
