source /questions/_shared/exam.sh
eq "Annotation is set" ix-old ingress/legacy '{.metadata.annotations.nginx\.ingress\.kubernetes\.io/rewrite-target}' /
