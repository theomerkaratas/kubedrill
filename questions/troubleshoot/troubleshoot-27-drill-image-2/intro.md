ImagePullBackOff almost always means a typo in the image.

```text
kubectl get pods
kubectl describe pod POD        read the Events
kubectl set image deployment/D CONTAINER=IMAGE
```
