source /questions/_shared/exam.sh
fresh_ns helm-108
fresh_dir /course/helm/108
learn_chart /course/helm/108/chart
printf 'replicas: 2\nmessage: from-the-file\n' | put /course/helm/108/prod.yaml
