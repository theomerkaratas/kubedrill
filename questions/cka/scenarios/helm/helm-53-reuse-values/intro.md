A plain `helm upgrade --set a=b` starts again from the chart defaults, plus `a=b`. To keep what was set before:

```text
helm upgrade NAME CHART --reuse-values --set a=b
```
