#!/bin/bash

echo "tarting HDFS...\n"
echo "  "
start-dfs.sh

echo "Starting YARN..."
echo "  "
start-yarn.sh
ECHO "  "
echo "Checking cluster status..."
echo "  "
jps
echo "  "
echo "HDFS and YARN cluster started successfully!"
