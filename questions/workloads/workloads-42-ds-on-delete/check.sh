source /questions/_shared/exam.sh
eq "OnDelete" workloads-42 ds/shipper '{.spec.updateStrategy.type}' OnDelete
