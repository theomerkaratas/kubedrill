source /questions/_shared/learn.sh
fresh_ns h43
fresh_dir /course/h43
learn_chart /course/h43/chart

helm install ledger /course/h43/chart -n h43
for m in two three four; do helm upgrade ledger /course/h43/chart -n h43 --set message=$m; done
