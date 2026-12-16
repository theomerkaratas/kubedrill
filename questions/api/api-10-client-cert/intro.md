Two different failures, which are easy to mix up:

```text
401 Unauthorized   I don't know who you are     (bad or missing credentials)
403 Forbidden      I know who you are, and no   (RBAC)
```

There is also a second way to log in: a **client certificate**, with `--cert` and `--key`. That is what `admin.conf` contains.
