source /questions/_shared/exam.sh
fresh_ns config-36
fresh_dir /course/config/36
printf 'REGION=eu-central\nRETRIES=7\n' | put /course/config/36/app.env
