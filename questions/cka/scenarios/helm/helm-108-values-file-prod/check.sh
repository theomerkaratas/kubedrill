source /questions/_shared/exam.sh
eq "2 replicas from the file" helm-108 deploy/web-hello '{.spec.replicas}' 2
eq "The message from --set" helm-108 configmap/web-hello '{.data.message}' black-friday
