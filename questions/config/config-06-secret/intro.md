A **Secret** looks almost like a ConfigMap. Its values are stored **base64-encoded**, which is an encoding, not encryption. Anyone who may read the Secret can read the password:

```text
s3cr3t  ──base64──▶  czNjcjN0  ──base64 -d──▶  s3cr3t
```
