sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -f "/app/Schemas.sql"
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -c "COPY netflix FROM '/tmp/netflix_titles.csv' WITH (FORMAT csv, HEADER true);"
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -c "SELECT COUNT(*) FROM netflix;"
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -f "/app/Solutions of 15 business problems.sql"