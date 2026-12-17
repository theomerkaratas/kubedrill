The lab has no metrics-server, so you configure the HPA and the check reads it.

An HPA finds its workload through `scaleTargetRef`. If the name is wrong, the object is still accepted.
