source /questions/_shared/exam.sh
soon "Can read logs" 'kubectl auth can-i get pods --subresource=log -n rx-support --as=x --as-group=support'
run "Cannot exec" '! kubectl auth can-i create pods --subresource=exec -n rx-support --as=x --as-group=support'
