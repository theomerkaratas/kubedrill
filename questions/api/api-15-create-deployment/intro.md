For bigger objects, keep the body in a file and let curl read it:

```text
curl -X POST ... -H "Content-Type: application/json" --data-binary @deploy.json
```
