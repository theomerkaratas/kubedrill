Why does `kubectl get po` work? Because Pods have the short name `po`. A CRD can have them too:

```text
names:
  kind: Backup
  plural: backups
  shortNames: [bk]
```
