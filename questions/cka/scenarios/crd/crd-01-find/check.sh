source /questions/_shared/learn.sh
check "crd.txt has the CRD name" file_is /course/cr01/crd.txt backups.cr01.example.com
check "kind.txt has the Kind" file_is /course/cr01/kind.txt Backup
