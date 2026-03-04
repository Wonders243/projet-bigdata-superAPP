#!/bin/bash

echo "stopping YARN..."
stop-yarn.sh

echo "Stopping HDFS..."
stop-dfs.sh

echo "Checking cluster status..."
jps

echo "HDFS and YARN cluster stopped successfully!"