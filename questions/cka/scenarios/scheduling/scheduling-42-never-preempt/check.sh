source /questions/_shared/exam.sh
eq "Value 55000" default priorityclass/scheduling-42-polite '{.value}' 55000
eq "Never preempts" default priorityclass/scheduling-42-polite '{.preemptionPolicy}' Never
