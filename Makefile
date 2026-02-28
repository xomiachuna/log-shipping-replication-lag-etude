.PHONY: nothing
nothing:
	exit 1

.PHONY: up
up:
	docker compose up -d --force-recreate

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
	PGPASSWORD=postgres psql -h 0.0.0.0 -U postgres -f read.sql

.PHONY: backup
backup:
	docker compose exec -it primary pg_basebackup \
		--pgdata=/var/backups/$$(date --utc +%Y%m%d_%H%M%SZ) \
		--format=tar --gzip --compress=0 \
		--write-recovery-conf \
		--wal-method=stream \
		--label=basebackup \
		--progress \
		--username=postgres
	docker compose cp primary:/var/backups/ ./data/backups/

.PHONY: down
down:
	docker compose down --volumes --remove-orphans
	sudo rm -rf data/ 

