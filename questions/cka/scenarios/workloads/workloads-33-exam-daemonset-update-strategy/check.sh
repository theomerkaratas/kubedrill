source /questions/_shared/exam.sh
eq "Strategy is OnDelete" wx-agents daemonset/collector '{.spec.updateStrategy.type}' OnDelete
eq "Template has the new image" wx-agents daemonset/collector '{.spec.template.spec.containers[0].image}' busybox:1.37
eq "The running Pod is still the old one" wx-agents pods '{.items[0].spec.containers[0].image}' busybox:1.36
