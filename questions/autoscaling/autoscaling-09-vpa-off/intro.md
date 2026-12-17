A **VerticalPodAutoscaler** changes how big the Pods are instead of how many there are. It is an add-on. This lab has its resource type but not its controllers, so you write the object and the check reads it.

```text
updateMode: "Off"       only recommend
updateMode: "Initial"   set requests on new Pods
updateMode: "Recreate"  evict Pods to apply
```
