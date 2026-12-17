source /questions/_shared/exam.sh
eq "Sidecar image" kx-side deployment/web '{.spec.template.spec.containers[?(@.name=="log-agent")].image}' busybox:1.36
eq "web is still there" kx-side deployment/web '{.spec.template.spec.containers[?(@.name=="web")].image}' nginx:1.27-alpine
