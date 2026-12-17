Some apps read their memory limit only at startup. `resizePolicy` says what a resize means for the container:

```text
resizePolicy:
- {resourceName: cpu,    restartPolicy: NotRequired}
- {resourceName: memory, restartPolicy: RestartContainer}
```
