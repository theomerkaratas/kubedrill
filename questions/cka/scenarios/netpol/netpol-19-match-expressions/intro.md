`matchLabels` can only say equals. `matchExpressions` can say *one of*:

```text
matchExpressions:
- {key: env, operator: In, values: [a, b]}
```
