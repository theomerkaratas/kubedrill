source /questions/_shared/exam.sh
eq "The Deployment is unchanged" tx-ml deployment/trainer '{.spec.template.spec.nodeSelector.kubedrill\.io/accelerator}' a100
up "trainer is ready" tx-ml deployment/trainer
