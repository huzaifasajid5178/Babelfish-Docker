#!/bin/bash
# copyfiles.sh - Copy files to Babelfish container

# Get the container IP address dynamically
CONTAINER_ID=$(docker ps --filter "ancestor=babelfishpg-175" --format "{{.ID}}")
CONTAINER_IP=$(docker inspect $CONTAINER_ID --format="{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}")

echo "Container ID: $CONTAINER_ID"
echo "Container IP: $CONTAINER_IP"

# Copy to the backup directory
# scp /path/to/your/file.sql postgres@$CONTAINER_IP:/var/lib/babelfish/bbf_backups/

# Or copy to the postgres user home
# scp /path/to/your/file.sql postgres@$CONTAINER_IP:/var/lib/babelfish/

# Alternative: Use docker cp (if container is running locally)
# docker cp /path/to/your/file.sql $CONTAINER_ID:/var/lib/babelfish/bbf_backups/

# Example usage:
# scp example_data.sql postgres@$CONTAINER_IP:/var/lib/babelfish/bbf_backups/

# To copy the example_data.sql file (uncomment the line below):
# scp example_data.sql postgres@$CONTAINER_IP:/var/lib/babelfish/bbf_backups/

# To copy using docker cp instead (recommended for local containers):
# docker cp example_data.sql $CONTAINER_ID:/var/lib/babelfish/bbf_backups/

# ===========================================
# COPY BACKUP FILES TO CONTAINER
# ===========================================

# First, create the directory structure in the container
echo "Creating directory structure in container..."
docker exec $CONTAINER_ID mkdir -p /var/lib/babelfish/bbf_backups/fzdevelop_cadm/2025-09-08_0246

# Copy the TAR file
echo "Copying fzdevelop_cadm.tar..."
docker cp "C:/Users/rmosw/Downloads/bbf_backups/fzdevelop_cadm/2025-09-08_0246/fzdevelop_cadm.tar" $CONTAINER_ID:/var/lib/babelfish/bbf_backups/fzdevelop_cadm/2025-09-08_0246/

# Copy the PGSQL file
echo "Copying fzdevelop_cadm.pgsql..."
docker cp "C:/Users/rmosw/Downloads/bbf_backups/fzdevelop_cadm/2025-09-08_0246/fzdevelop_cadm.pgsql" $CONTAINER_ID:/var/lib/babelfish/bbf_backups/fzdevelop_cadm/2025-09-08_0246/

echo "Files copied successfully!"
echo "Location in container: /var/lib/babelfish/bbf_backups/fzdevelop_cadm/2025-09-08_0246/"

docker cp "/mnt/c/Users/rmosw/Downloads/bbf_backups/fzdevelop_cadm/2025-09-08_0246/fzdevelop_cadm.tar" d1f15766550a:/var/lib/babelfish/bbf_backups/fzdevelop_cadm/2025-09-08_0246/
