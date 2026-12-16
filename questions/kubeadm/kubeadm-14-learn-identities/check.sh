source /questions/_shared/learn.sh
check "scheduler.txt has the scheduler's user name" file_is /course/ka14/scheduler.txt system:kube-scheduler
check "controller-manager.txt has the controller manager's user name" file_is /course/ka14/controller-manager.txt system:kube-controller-manager
