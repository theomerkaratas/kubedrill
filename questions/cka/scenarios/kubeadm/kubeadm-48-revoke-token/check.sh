source /questions/_shared/exam.sh
gone "kd9902 is revoked" kube-system secret/bootstrap-token-kd9902
run "kd9903 still exists" 'kubectl -n kube-system get secret bootstrap-token-kd9903'
