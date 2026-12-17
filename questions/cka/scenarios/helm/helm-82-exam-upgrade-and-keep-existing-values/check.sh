source /questions/_shared/exam.sh
eq "3 replicas" hx-crm deployment/portal-hello '{.spec.replicas}' 3
eq "The message was kept" hx-crm configmap/portal-hello '{.data.message}' crm-eu
