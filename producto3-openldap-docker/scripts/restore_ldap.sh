#!/bin/bash
# restore_ldap.sh
# Restaura la imagen y el volumen de datos a partir de un backup previo

set -e

BACKUP_DIR="${1:-./backup}"
IMG_NAME="ldapmedicalia-backup"
NEW_CONTAINER="ldapmedicalia-restored"
VOLUME_NAME="ldap_data_restored"

echo "[+] Cargando imagen desde tar..."
docker load -i "${BACKUP_DIR}/${IMG_NAME}.tar"

echo "[+] Creando volumen vacío para restaurar datos..."
docker volume create "$VOLUME_NAME"

echo "[+] Restaurando datos al volumen..."
docker run --rm   -v "${VOLUME_NAME}:/data"   -v "${BACKUP_DIR}:/backup"   alpine tar -xzvf /backup/openldap-data-backup.tar.gz -C /data

echo "[+] Lanzando nuevo contenedor restaurado..."
docker run -d   --name "$NEW_CONTAINER"   -p 389:389 -p 636:636   -v "${VOLUME_NAME}:/var/lib/ldap"   "$IMG_NAME"

echo "[+] Restauración completada. Contenedor: ${NEW_CONTAINER}"
