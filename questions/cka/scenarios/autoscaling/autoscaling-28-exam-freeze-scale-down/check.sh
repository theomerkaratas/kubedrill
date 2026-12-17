source /questions/_shared/exam.sh
eq "Scale down is disabled" ux-promo hpa/landing '{.spec.behavior.scaleDown.selectPolicy}' Disabled
eq "maxReplicas unchanged" ux-promo hpa/landing '{.spec.maxReplicas}' 8
