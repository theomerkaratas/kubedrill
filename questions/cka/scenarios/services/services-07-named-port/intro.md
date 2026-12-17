`targetPort` can be a **name** instead of a number:

```text
container                     Service
ports:                        ports:
- name: http          ◀────   - port: 80
  containerPort: 8080           targetPort: http
```

If the app moves to another port later, the Service doesn't change.
