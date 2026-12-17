source /questions/_shared/exam.sh
kubectl taint node cka-worker kubedrill.io/maint-33=yes:PreferNoSchedule --overwrite
