source /questions/_shared/exam.sh
run "Ready" 'grep -qx "Ready=True" /course/monitoring-34/conditions'
run "MemoryPressure" 'grep -qx "MemoryPressure=False" /course/monitoring-34/conditions'
run "DiskPressure" 'grep -qx "DiskPressure=False" /course/monitoring-34/conditions'
