There is no deny rule, but a selector can be negative:

```text
{key: role, operator: NotIn, values: [x]}   matches Pods where role is not x
```
