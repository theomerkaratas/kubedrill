source /questions/_shared/exam.sh
eq "Match" gx-api httproutes.gateway.networking.k8s.io/users '{.spec.rules[0].matches[0].path.value}' /api/users
eq "Rewrite" gx-api httproutes.gateway.networking.k8s.io/users '{.spec.rules[0].filters[0].urlRewrite.path.replacePrefixMatch}' /
