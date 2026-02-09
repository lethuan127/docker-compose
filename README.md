docker run --interactive --tty --rm \
    --volume=./neo4j_db/data:/data \
    --volume=./neo4j_db/backups:/backups \
    neo4j:5.21.0 \
neo4j-admin database load neo4j --from-path=/backups