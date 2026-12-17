source /questions/_shared/learn.sh
fresh_ns rb05
fresh_dir /course/rb05
kubectl -n rb05 create serviceaccount bot
kubectl -n rb05 create configmap feature-flags --from-literal=dark=on
kubectl -n rb05 create configmap payroll --from-literal=ceo=a-lot
