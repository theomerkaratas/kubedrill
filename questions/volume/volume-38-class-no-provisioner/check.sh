source /questions/_shared/exam.sh
eq "Binding mode" default sc/volume-38-local '{.volumeBindingMode}' WaitForFirstConsumer
eq "Reclaim policy" default sc/volume-38-local '{.reclaimPolicy}' Retain
