When there isn't room for everyone, **priority** decides who waits, and who may push others out (preemption).

```text
PriorityClass  batch-low   value  1000
PriorityClass  critical    value 90000   ◀── scheduled first

Pod:  priorityClassName: critical
```
