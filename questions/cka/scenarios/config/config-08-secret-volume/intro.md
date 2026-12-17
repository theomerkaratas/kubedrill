Secrets can be mounted like ConfigMaps, and you can set the permissions of the files:

```text
volumes:
- name: creds
  secret:
    secretName: db
    defaultMode: 0400     owner may read, nobody else
```
