source /questions/_shared/exam.sh
fresh_dir /course/sim-l/2
for p in l-batch:120000 l-frontend:640000 l-payments:910000; do
  kubectl delete priorityclass ${p%%:*} --ignore-not-found
  kubectl create priorityclass ${p%%:*} --value=${p##*:}
done
