When a Deployment has fewer Pods than replicas and none are Pending, the Pods were never created. Look at the ReplicaSet events: admission control, such as a ResourceQuota, rejects them there.
