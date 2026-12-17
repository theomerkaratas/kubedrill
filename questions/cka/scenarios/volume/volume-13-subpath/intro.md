Mounting a ConfigMap on `/etc` would hide everything else in `/etc`. `subPath` mounts just one entry:

```text
mountPath: /etc/app.conf
subPath: app.conf
```
