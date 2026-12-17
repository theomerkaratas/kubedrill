source /questions/_shared/exam.sh
eq "minAvailable 2" scheduling-41 pdb/api-pdb '{.spec.minAvailable}' 2
eq "Selects app=api" scheduling-41 pdb/api-pdb '{.spec.selector.matchLabels.app}' api
