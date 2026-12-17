Kubernetes has no user table. When something connects with a client certificate, **the certificate says who it is**:

```text
certificate subject      the API server reads it as
  CN = alice       ──▶     user  alice
  O  = developers  ──▶     group developers
```

Then RBAC decides what that user may do.

So the files in `/etc/kubernetes/*.conf` are really logins. `admin.conf` is you. `scheduler.conf` is the scheduler. `controller-manager.conf` is the controller manager. Each contains a different certificate, so each gets different permissions.
