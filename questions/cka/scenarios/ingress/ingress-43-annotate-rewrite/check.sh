source /questions/_shared/exam.sh
eq "Annotation is set" ingress-43 ingress/docs '{.metadata.annotations.nginx\.ingress\.kubernetes\.io/rewrite-target}' /
