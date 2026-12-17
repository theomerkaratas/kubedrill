source /questions/_shared/learn.sh
fresh_ns h42
fresh_dir /course/h42
learn_chart /course/h42/chart

put /course/h42/team.yaml <<'EOF'
replicas: 2
message: from-team
EOF
put /course/h42/prod.yaml <<'EOF'
replicas: 3
EOF
