#!/bin/bash

set -e  # Exit on any error

echo "Starting Netflix SQL Analysis Pipeline..."
echo "==========================================="

# 1. Create schema
echo "Step 1: Creating database schema..."
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -f "/app/Schemas.sql"

# 2. Load data
echo "Step 2: Loading Netflix data from CSV..."
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -c "COPY netflix FROM '/tmp/netflix_titles.csv' WITH (FORMAT csv, HEADER true);"

# 3. Verify data load
echo "Step 3: Verifying data load..."
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db -c "SELECT COUNT(*) FROM netflix;"


# Use cat to pipe the file content directly (most reliable)
cat "Solutions of 15 business problems.sql" | sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db