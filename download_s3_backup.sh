#!/bin/bash

# Prompt the user to enter the S3 path
echo "Please enter the S3 path:"
read s3_path

# Define your local base directory
local_base_dir="./bbf_backups"

# Extract the folder name and timestamp from the S3 path
folder_name=$(echo "$s3_path" | awk -F'/' '{print $6}')
timestamp=$(echo "$s3_path" | awk -F'/' '{print $7}')

# Create the local directory structure dynamically
local_dir="$local_base_dir/$folder_name/$timestamp"
mkdir -p "$local_dir"

# Now, copy the files from S3 to the dynamically created local directory
aws s3 cp "$s3_path" "$local_dir" --recursive