source /questions/_shared/learn.sh
check "The rewrite-target annotation is /" is ig08 ingress/legacy '{.metadata.annotations.nginx\.ingress\.kubernetes\.io/rewrite-target}' /
