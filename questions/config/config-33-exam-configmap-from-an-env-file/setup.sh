source /questions/_shared/exam.sh
fresh_ns cx-app
fresh_dir /course/config-33
node_sh <<'KUBEDRILL_SETUP'
printf 'QUEUE=orders\nWORKERS=6\n' > /course/config-33/app.env
KUBEDRILL_SETUP
