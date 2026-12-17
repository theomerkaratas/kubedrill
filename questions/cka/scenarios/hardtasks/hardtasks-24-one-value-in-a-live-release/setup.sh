source /questions/_shared/constraint.sh
fresh_dir /course/hard/24
fresh_ns hard-helm
learn_chart /course/hard/24/chart
helm install status-page /course/hard/24/chart -n hard-helm --set message=maintenance-window --set image.tag=1.29-alpine
