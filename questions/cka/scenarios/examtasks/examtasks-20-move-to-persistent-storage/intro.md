An `emptyDir` is deleted with its Pod. Moving an app to a PersistentVolumeClaim is a change to the Pod template's `volumes`, the container's `volumeMounts` can stay exactly as they are.
