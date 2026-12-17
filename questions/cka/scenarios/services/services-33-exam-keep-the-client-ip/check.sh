source /questions/_shared/exam.sh
eq "externalTrafficPolicy is Local" dx-waf service/waf '{.spec.externalTrafficPolicy}' Local
