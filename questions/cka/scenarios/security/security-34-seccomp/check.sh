source /questions/_shared/exam.sh
eq "RuntimeDefault" security-34 pod/filtered '{.spec.securityContext.seccompProfile.type}' RuntimeDefault
