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

# 4. Run analysis queries
echo "Step 4: Running business analysis queries..."
echo "This may take a moment..."

# Use interactive mode to handle the multi-query file properly
sudo docker exec -i postgres_alpine psql -U postgres -d netflix_db << EOF
\i /app/Solutions of 15 business problems.sql
EOF

echo "==========================================="