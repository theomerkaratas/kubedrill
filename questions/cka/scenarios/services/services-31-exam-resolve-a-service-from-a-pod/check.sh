source /questions/_shared/exam.sh
run "The file has the Service IP" 'grep -q "$(kubectl get svc kubernetes -o jsonpath={.spec.clusterIP})" /course/services-31/lookup'
