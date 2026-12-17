source /questions/_shared/exam.sh
fresh_ns config-40
fresh_dir /course/config/40
on "$CONTROLPLANE" "printf '\377\376\000\001drill' > /course/config/40/logo.bin"
