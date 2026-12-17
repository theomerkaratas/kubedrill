source /questions/_shared/exam.sh
eq "Tolerates for 300s" sx-drain pod/patient '{.spec.tolerations[?(@.key=="kubedrill.io/maintenance")].tolerationSeconds}' 300
eq "Effect NoExecute" sx-drain pod/patient '{.spec.tolerations[?(@.key=="kubedrill.io/maintenance")].effect}' NoExecute
