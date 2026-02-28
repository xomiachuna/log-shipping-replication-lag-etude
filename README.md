# Log Shipping replication demo
This demo is intended to showcase the lag one might observe when
having a hot standby (a read replica).

## Setup
1. Start the primary with wal-archiving enabled (saves the wal logs to `./data/wal`)
```
make up
```
2. Seed the database (schema and initial data)
```
make seed
```
3. Run a write
```
make write
```
4. Observer the change on primary
```
make read-primary
```
5. Create a basebackup (placed in `data/backups`)
```
make backup
```
## Teardown
```
make down
```
