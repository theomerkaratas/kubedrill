source /questions/_shared/exam.sh
eq "Filter type" gx-www httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].type}' RequestRedirect
eq "Scheme" gx-www httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].requestRedirect.scheme}' https
eq "Status" gx-www httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].requestRedirect.statusCode}' 301
