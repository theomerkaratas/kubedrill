source /questions/_shared/learn.sh
fresh_ns h47
fresh_dir /course/h47
learn_chart /course/h47/chart

helm install shop /course/h47/chart -n h47 --set replicas=3
