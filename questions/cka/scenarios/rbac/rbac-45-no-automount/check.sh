source /questions/_shared/exam.sh
eq "Automount is off" rbac-45 pod/static-site '{.spec.automountServiceAccountToken}' false
