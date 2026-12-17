source /questions/_shared/learn.sh
fresh_ns h44
fresh_dir /course/h44
learn_chart /course/h44/chart

helm install paint /course/h44/chart -n h44 --set message=blue
helm upgrade paint /course/h44/chart -n h44 --set message=red
