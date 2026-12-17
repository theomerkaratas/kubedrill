The lab runs metrics-server, so about a minute after the HPA exists, `kubectl get hpa` shows the real usage instead of `<unknown>`. The check reads the HPA, so you don't have to generate load.

The same window exists for the other direction, under `scaleUp`. Its default is 0.
