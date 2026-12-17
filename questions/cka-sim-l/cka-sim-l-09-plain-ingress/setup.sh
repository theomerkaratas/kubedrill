source /questions/_shared/exam.sh
fresh_ns l-menu
kubectl -n l-menu create deployment menu-site --image=nginx:1.27-alpine
kubectl -n l-menu expose deployment menu-site --name=menu-site-svc --port=80
