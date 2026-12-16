source /questions/_shared/troubleshoot.sh
fresh_ns ts-audit
kubectl -n ts-audit create serviceaccount reporter
kubectl -n ts-audit create role pod-reader --verb=get --resource=pods
kubectl -n ts-audit create rolebinding reporter --role=pod-reader --serviceaccount=ts-audit:reporter
