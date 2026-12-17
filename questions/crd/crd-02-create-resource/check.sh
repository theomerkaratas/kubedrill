source /questions/_shared/learn.sh
check "Backup nightly exists with database orders" is cr02 backups.cr02.example.com/nightly '{.spec.database}' orders
