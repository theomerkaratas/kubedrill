source /questions/_shared/exam.sh
fresh_ns admission-36
kubectl delete validatingadmissionpolicybinding,validatingadmissionpolicy admission-36-max-replicas --ignore-not-found
