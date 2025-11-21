#!/bin/bash
# backup_ldap.sh
# Copia de seguridad de la imagen y de los datos del contenedor ldapmedicalia

set -e

BACKUP_DIR="${1:-./backup}"
IMG_NAME="ldapmedicalia-backup"
CONTAINER_NAME="ldapmedicalia"
VOLUME_NAME="ldap_data"  # ajusta si usas otro nombre en docker-compose

mkdir -p "$BACKUP_DIR"

echo "[+] Deteniendo contenedor ${CONTAINER_NAME}..."
docker stop "$CONTAINER_NAME"

echo "[+] Creando imagen de backup..."
docker commit "$CONTAINER_NAME" "$IMG_NAME"

echo "[+] Guardando imagen en tar..."
docker save -o "${BACKUP_DIR}/${IMG_NAME}.tar" "$IMG_NAME"

echo "[+] Empaquetando datos del volumen..."
docker run --rm   -v "${VOLUME_NAME}:/data"   -v "${BACKUP_DIR}:/backup"   alpine tar -czvf /backup/openldap-data-backup.tar.gz -C /data .

echo "[+] Backup completado en ${BACKUP_DIR}"
