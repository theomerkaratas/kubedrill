source /questions/_shared/learn.sh
fresh_ns sv12
fresh_dir /course/sv12
kubectl -n sv12 create service nodeport web --tcp=80:80
