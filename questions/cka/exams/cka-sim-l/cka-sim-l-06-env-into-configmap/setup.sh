source /questions/_shared/exam.sh
fresh_ns l-badge
kubectl -n l-badge create deployment badge-web --image=nginx:1.27-alpine
kubectl -n l-badge set env deployment badge-web BADGE_COLOR=orange
