source /questions/_shared/exam.sh
fresh_ns ckad-helm-upgrade
fresh_dir /course/ckad/helm-upgrade
learn_chart /course/ckad/helm-upgrade/hello
helm install shop /course/ckad/helm-upgrade/hello -n ckad-helm-upgrade
