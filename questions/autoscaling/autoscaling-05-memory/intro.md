The lab has no metrics-server, so you configure the HPA and the check reads it.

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
