source /questions/_shared/exam.sh
fresh_ns k-booking
kubectl -n k-booking create deployment booking-app --image=nginx:1.27-alpine
kubectl -n k-booking set resources deployment booking-app --requests=cpu=20m
