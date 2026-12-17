source /questions/_shared/exam.sh
eq "Window" ux-video hpa/encoder '{.spec.behavior.scaleDown.stabilizationWindowSeconds}' 240
eq "One Pod" ux-video hpa/encoder '{.spec.behavior.scaleDown.policies[0].value}' 1
eq "Per 60s" ux-video hpa/encoder '{.spec.behavior.scaleDown.policies[0].periodSeconds}' 60
