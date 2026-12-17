A policy port can be a **name** from the Pod spec instead of a number:

```text
container:  ports: [{name: web, containerPort: 8080}]
policy:     ports: [{port: web}]
```
