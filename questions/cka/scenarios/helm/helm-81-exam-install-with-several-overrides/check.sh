source /questions/_shared/exam.sh
run "Release checkout is deployed" 'helm status checkout -n hx-payments | grep -q deployed'
eq "2 replicas" hx-payments deployment/checkout-hello '{.spec.replicas}' 2
eq "Message is payments-live" hx-payments configmap/checkout-hello '{.data.message}' payments-live
