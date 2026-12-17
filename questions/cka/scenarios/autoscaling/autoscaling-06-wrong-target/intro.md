The lab runs metrics-server, so about a minute after the HPA exists, `kubectl get hpa` shows the real usage instead of `<unknown>`. The check reads the HPA, so you don't have to generate load.

An HPA finds its workload through `scaleTargetRef`. If the name is wrong, the object is still accepted.
