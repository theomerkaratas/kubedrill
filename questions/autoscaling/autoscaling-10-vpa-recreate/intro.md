A **VerticalPodAutoscaler** changes how big the Pods are instead of how many there are. It is an add-on. This lab has its resource type but not its controllers, so you write the object and the check reads it.

In `Recreate` mode the VPA evicts Pods whose requests are far off, and their replacements start with the recommended values.
