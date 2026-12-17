source /questions/_shared/learn.sh
check "ConfigMap settings exists with the team label" is ad08 configmap/settings '{.metadata.labels.team}' 'payments'
p() { [ "$(kubectl get validatingadmissionpolicybinding ad08-team-label -o jsonpath='{.spec.validationActions[0]}')" = Deny ]; }
check "The policy is still enforced" p
