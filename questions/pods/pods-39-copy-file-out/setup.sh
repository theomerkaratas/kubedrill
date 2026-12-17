source /questions/_shared/exam.sh
fresh_ns pods-39
fresh_dir /course/pods/39
kubectl -n pods-39 run box --image=busybox:1.36 --command -- sh -c 'echo "score 97.3" > /var/result.txt; sleep infinity'
kubectl -n pods-39 wait --for=condition=Ready pod/box --timeout=180s
