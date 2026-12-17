source /questions/_shared/exam.sh
eq "RuntimeDefault" hx-sec pod/parser '{.spec.securityContext.seccompProfile.type}' RuntimeDefault
soon "Seccomp is active in the container" 'kubectl -n hx-sec exec parser -- grep -Eq "^Seccomp:.*2" /proc/1/status'
