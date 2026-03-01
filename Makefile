.PHONY: nothing
nothing:
	exit 1

.PHONY: up
up:
	docker compose up primary -d --force-recreate

.PHONY: seed
seed:
	PGPASSWORD=postgres psql -h 0.0.0.0 -U postgres -f schema.sql
	PGPASSWORD=postgres psql -h 0.0.0.0 -U postgres -f data.sql

.PHONY: write
write:
	PGPASSWORD=postgres psql -h 0.0.0.0 -U postgres -f write.sql

.PHONY: read
read: read-primary

.PHONY: read-primary
read-primary:
	@PGPASSWORD=postgres psql -h 0.0.0.0 -U postgres -f read.sql

.PHONY: read-replica
read-replica:
	@PGPASSWORD=postgres psql -h 0.0.0.0 -p 5433 -U postgres -f read.sql

.PHONY: restore-backup
restore-backup:
	docker compose down secondary
	sudo rm -rf data/secondary/
	mkdir -p data/secondary
	ls -t data/backups/*/base.tar | head -1 | xargs -I{} tar xvf {} --directory data/secondary
	touch data/secondary/standby.signal
	docker compose up secondary -d --force-recreate

.PHONY: backup
backup:
	mkdir -p data/backups/
	docker compose exec -it primary rm -rf /var/backup
	docker compose exec -it primary pg_basebackup \
		--pgdata=/var/backup \
		--format=tar --gzip --compress=0 \
		--write-recovery-conf \
		--wal-method=stream \
		--label=basebackup \
		--progress \
		--username=postgres
	docker compose cp primary:/var/backup ./data/backups/$$(date --utc +%Y%m%d_%H%M%SZ)


.PHONY: down
down:
	docker compose down --volumes --remove-orphans
	sudo rm -rf data/ 

