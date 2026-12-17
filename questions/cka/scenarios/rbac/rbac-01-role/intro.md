RBAC always answers one sentence: **who** may do **what** to **which things**.

```text
Role          what:  get, list  on  pods
   ▲
RoleBinding   glue
   ▼
ServiceAccount  who:  bot
```

Test it without logging in as them: `kubectl auth can-i list pods --as=system:serviceaccount:NS:bot`
