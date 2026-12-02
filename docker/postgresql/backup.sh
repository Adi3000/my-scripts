#!/bin/bash
source /etc/default/postgresql
for db in $(echo $POSTGRES_MULTIPLE_DATABASES | tr ',' ' '); do
    docker exec -i postgres pg_dump  -U $db $db > /home/postgres/backup/${db}.dmp 2>> /home/postgres/backup/backup.log
done
source /etc/default/mariadb
export MYSQL_PWD
for db in $MYSQL_DB_NAMES ; do
    mariadb-dump -h $MYSQL_HOSTNAME -P $MYSQL_PORT -u $MYSQL_USER --ssl --single-transaction --routines --triggers $db > /home/postgres/backup/${db}.mysql.dmp 2>> /home/postgres/backup/backup.log
done

