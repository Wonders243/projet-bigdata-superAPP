#!/bin/bash

PROJECT_ROOT=$(pwd)
HDFS_RAW_DIR="/data/nova/raw"

CSV_TRANSACTIONS="$PROJECT_ROOT/data/raw/nova_interactions_massive.csv"
CSV_USERS="$PROJECT_ROOT/data/raw/nova_users_large.csv"
CSV_SERVICES="$PROJECT_ROOT/data/raw/nova_services_large.csv"

echo "Project root: $PROJECT_ROOT"
echo "Création des dossiers HDFS"

# Création des dossiers HDFS
hdfs dfs -mkdir -p "$HDFS_RAW_DIR/transactions"
hdfs dfs -mkdir -p "$HDFS_RAW_DIR/services"
hdfs dfs -mkdir -p "$HDFS_RAW_DIR/users"

# Vérification locale
if [ ! -f "$CSV_TRANSACTIONS" ] || [ ! -f "$CSV_USERS" ] || [ ! -f "$CSV_SERVICES" ]; then
    echo "Erreur : un ou plusieurs fichiers CSV sont manquants en local"
    exit 1
fi

upload_if_not_exists () {
    LOCAL_FILE=$1
    HDFS_DIR=$2
    FILE_NAME=$(basename "$LOCAL_FILE")

    if hdfs dfs -test -e "$HDFS_DIR/$FILE_NAME"; then
        echo "$FILE_NAME existe déjà dans HDFS, envoi ignoré"
    else
        echo "Envoi de $FILE_NAME vers HDFS"
        hdfs dfs -put "$LOCAL_FILE" "$HDFS_DIR/"
    fi
}

upload_if_not_exists "$CSV_TRANSACTIONS" "$HDFS_RAW_DIR/transactions"
upload_if_not_exists "$CSV_USERS" "$HDFS_RAW_DIR/users"
upload_if_not_exists "$CSV_SERVICES" "$HDFS_RAW_DIR/services"

echo "Traitement terminé"
