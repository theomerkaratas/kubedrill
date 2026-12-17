Policies only ever **add** permissions. There is no order and no deny rule, so a default deny is opened up by creating another policy.

```text
ingress:
- {}        one empty rule = allow from anywhere
ingress: [] no rules       = allow from nowhere
```
