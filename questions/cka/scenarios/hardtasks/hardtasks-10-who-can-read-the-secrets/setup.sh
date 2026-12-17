source /questions/_shared/constraint.sh
fresh_dir /course/hard/10
fresh_ns hard-audit
for sa in web worker exporter; do kubectl -n hard-audit create serviceaccount $sa; done
kubectl -n hard-audit create role pod-view --verb=get,list --resource=pods
kubectl -n hard-audit create role config-view --verb=get,list --resource=configmaps
kubectl -n hard-audit create role metrics-view --verb=get,list --resource=secrets
kubectl -n hard-audit create rolebinding web --role=pod-view --serviceaccount=hard-audit:web
kubectl -n hard-audit create rolebinding worker --role=config-view --serviceaccount=hard-audit:worker
kubectl -n hard-audit create rolebinding exporter --role=pod-view --serviceaccount=hard-audit:exporter
kubectl -n hard-audit create rolebinding exporter-metrics --role=metrics-view --serviceaccount=hard-audit:exporter
freeze h10 roles hard-audit '{range .items[*]}{.metadata.uid} {.rules};{end}'
