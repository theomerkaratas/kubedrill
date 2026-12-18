source /questions/_shared/exam.sh
fresh_ns ckad-secret-volume-mode
fresh_dir /course/ckad/secret-volume-mode
kubectl -n ckad-secret-volume-mode create secret generic signing-key --from-literal=key.pem='-----fake key-----'
