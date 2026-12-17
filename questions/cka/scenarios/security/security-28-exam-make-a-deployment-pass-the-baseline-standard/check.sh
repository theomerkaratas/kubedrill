source /questions/_shared/exam.sh
eq "Still enforcing baseline" default namespace/hx-base '{.metadata.labels.pod-security\.kubernetes\.io/enforce}' baseline
up "agent is running" hx-base deployment/agent
