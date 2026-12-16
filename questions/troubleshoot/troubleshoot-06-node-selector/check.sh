source /questions/_shared/troubleshoot.sh
unlabelled() { [ -z "$(kubectl get nodes -l accelerator=gpu -o name)" ]; }
check "Deployment trainer has no nodeSelector" is ts-ml deployment/trainer '{.spec.template.spec.nodeSelector}' ""
check "No node was relabelled to make it fit" unlabelled
check "Deployment trainer is running" rolled_out ts-ml trainer
