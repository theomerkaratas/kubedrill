source /questions/_shared/constraint.sh
S=system:serviceaccount:harder-03:ci
yes_() { [ "$(kubectl auth can-i "$1" "$2" -n harder-03 --as=$S)" = yes ]; }
no_() { [ "$(kubectl auth can-i "$1" "$2" -n harder-03 --as=$S)" = no ]; }
check "ci can create Deployments" yes_ create deployments.apps
check "ci can patch Deployments" yes_ patch deployments.apps
check "ci can read Pod logs" yes_ get pods/log
check "ci can get ConfigMaps" yes_ get configmaps
check "ci cannot read Secrets" no_ get secrets
check "ci cannot list Secrets" no_ list secrets
check "ci cannot delete Deployments" no_ delete deployments.apps
check "ci cannot delete Pods" no_ delete pods
frozen "The Role was edited, not recreated" h03r role/ci-deployer harder-03 '{.metadata.uid}'
frozen "The RoleBinding is untouched" h03b rolebinding/ci-deployer harder-03 '{.metadata.uid} {.subjects} {.roleRef}'
