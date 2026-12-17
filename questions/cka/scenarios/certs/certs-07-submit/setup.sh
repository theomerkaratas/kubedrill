source /questions/_shared/learn.sh
fresh_ns ct07
fresh_dir /course/ct07
kubectl delete csr ct07-user --ignore-not-found
on "$CONTROLPLANE" 'cd /course/ct07; openssl genrsa -out user.key 2048 2>/dev/null; openssl req -new -key user.key -subj /CN=omar -out user.csr'
