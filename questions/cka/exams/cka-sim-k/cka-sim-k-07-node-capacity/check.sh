source /questions/_shared/exam.sh
run "cpu.txt is right" '[ "$(xargs < /course/sim-k/7/cpu.txt)" = "cpu: $(kubectl get node cka-worker -o jsonpath="{.status.capacity.cpu}")" ]'
run "memory.txt is right" '[ "$(xargs < /course/sim-k/7/memory.txt)" = "memory: $(kubectl get node cka-worker -o jsonpath="{.status.capacity.memory}")" ]'
