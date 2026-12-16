An **ExternalName** Service is only a DNS alias (a CNAME). No Pods, no selector, no proxying.

```text
app connects to  db  ──DNS──▶  db.prod.example.com
```

Move the database later and you change the Service, not the app.
