source /questions/_shared/exam.sh
eq "Policy is Retain" default pv/volume-37-pv '{.spec.persistentVolumeReclaimPolicy}' Retain
