source /questions/_shared/exam.sh
kubectl delete namespace team-aquila --ignore-not-found --timeout=180s
for pv in $(kubectl get pv -o jsonpath='{range .items[?(@.spec.storageClassName=="local-retain")]}{.metadata.name}{"\n"}{end}'); do kubectl delete pv "$pv" --timeout=60s; done
kubectl delete storageclass local-retain --ignore-not-found
fresh_ns team-aquila
