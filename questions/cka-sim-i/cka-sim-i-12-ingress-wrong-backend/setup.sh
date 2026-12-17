source /questions/_shared/exam.sh
fresh_ns i-tickets
kubectl -n i-tickets create deployment tickets-app --image=nginx:1.27-alpine
kubectl -n i-tickets expose deployment tickets-app --name=tickets-svc --port=3000 --target-port=80
kubectl -n i-tickets create ingress tickets-ing --rule='tickets.kubedrill.localhost/*=ticket-service:80'
