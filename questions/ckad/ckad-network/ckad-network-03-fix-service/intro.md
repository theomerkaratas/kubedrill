A Service sends traffic to Pods that match its `selector`, on `targetPort`. No endpoints mean the selector matches no *ready* Pod. Traffic that reaches the wrong port fails even with endpoints.
