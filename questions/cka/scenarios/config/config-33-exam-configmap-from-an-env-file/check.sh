source /questions/_shared/exam.sh
eq "QUEUE" cx-app configmap/app-env '{.data.QUEUE}' orders
eq "WORKERS" cx-app configmap/app-env '{.data.WORKERS}' 6
