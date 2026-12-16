source /questions/_shared/learn.sh
fresh_ns wl14
fresh_dir /course/wl14
kubectl -n wl14 create cronjob backup --image=busybox:1.36 --schedule='0 3 * * *' -- echo backup
