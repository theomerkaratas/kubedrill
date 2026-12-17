source /questions/_shared/learn.sh
fresh_ns h48
fresh_dir /course/h48
learn_chart /course/h48/chart

helm install news /course/h48/chart -n h48 --set image.tag=1.27-alpnie
