.PHONY: nothing
nothing:
	exit 1

.PHONY: up
up:
	docker compose up -d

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

.PHONY: down
down:
	docker compose down --volumes --remove-orphans
	sudo rm -rf data/ 
