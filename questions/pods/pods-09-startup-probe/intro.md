A liveness probe kills a container that needs a minute to start. A **startupProbe** holds the other probes back until it has succeeded once.

```text
allowed startup time = failureThreshold × periodSeconds
```
