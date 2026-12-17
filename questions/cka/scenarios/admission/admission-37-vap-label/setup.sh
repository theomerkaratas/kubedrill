source /questions/_shared/exam.sh
fresh_ns admission-37
kubectl delete validatingadmissionpolicybinding,validatingadmissionpolicy admission-37-owner --ignore-not-found
