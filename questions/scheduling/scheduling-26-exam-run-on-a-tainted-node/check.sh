source /questions/_shared/exam.sh
run "The taint is still set" 'kubectl get node cka-worker -o jsonpath="{.spec.taints}" | grep -q kubedrill.io/dedicated'
up "render is ready" sx-gpu deployment/render
