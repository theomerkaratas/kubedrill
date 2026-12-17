The lab runs metrics-server, so about a minute after the HPA exists, `kubectl get hpa` shows the real usage instead of `<unknown>`. The check reads the HPA, so you don't have to generate load.

`kubectl autoscale` is quick for CPU. For other metrics you write the `autoscaling/v2` YAML:

```text
metrics:
- type: Resource
  resource:
    name: memory
    target:
      type: Utilization
      averageUtilization: 70
```
