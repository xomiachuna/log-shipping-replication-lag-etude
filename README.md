# Log Shipping replication demo
This demo is intended to showcase the lag one might observe when
having a hot standby (a read replica). The setup is a basic wal-shipping
replication (no streaming), automated using docker compose and `psql`.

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
6. Restore a secondary from the latest backup (might require a sudo password to nuke
protected `./data/secondary` folder since it is owned by `postgres` user)
```
make restore-backup
```
To view the logs of the secondary:
```
docker compose logs secondary -f
```
7. View the difference between querying the primary and secondary:
```
watch make view-diff
```
In another terminal session make a write with `make write` and check the output
of the above command, should be like this (indicating a replication lag):
```
bash -c "diff -s <(make read-primary) <(make read-replica)"
4c4
<   2295
---
>   1725
make: *** [Makefile:55: view-diff] Error 1
```
After some time it will return back to showing something like this:
```
Files /proc/self/fd/11 and /proc/self/fd/12 are identical
```
meaning that the replication lag dissapeared.
## Teardown
This will require a sudo password to nuke the contents of `./data` which has
folders owned by postgres.
```
make down
```
