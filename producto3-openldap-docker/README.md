# Producto 3 – Servicio de directorios con OpenLDAP en Docker

En este producto se implanta un **servicio de directorios OpenLDAP** para Medicalia
usando contenedores Docker sobre Ubuntu, más una interfaz web de administración con
**phpLDAPadmin**.

El objetivo es proporcionar una alternativa en GNU/Linux al Directorio Activo de Windows,
manteniendo la misma estructura organizativa del departamento de Programación y sus
proyectos (Donaciones, Compras, Expansión).

## Componentes

- Host Ubuntu con:
  - Docker CE y plugins de `docker-compose`.
  - Red Docker dedicada `ldap-network`.
- Contenedor `osixia/openldap` con:
  - Organización: `Medicalia`
  - Dominio: `medicalia.org`
  - Admin DN: `cn=admin,dc=medicalia,dc=org`
- Contenedor `osixia/phpldapadmin` para administración vía web.

## Ficheros clave

- [`docker-compose.yml`](./docker-compose.yml)  
  Orquestación de OpenLDAP + phpLDAPadmin con red y volúmenes persistentes.

- [`ldif/medicalia_estructura.ldif`](./ldif/medicalia_estructura.ldif)  
  Estructura de la organización Medicalia:
  - `dc=medicalia,dc=org`
  - OU Programación
  - Proyectos Donaciones, Compras y Expansión
  - Usuarios (manager y miembros de cada proyecto).

- [`scripts/backup_ldap.sh`](./scripts/backup_ldap.sh)  
  Script de copia de seguridad de la imagen + datos del contenedor `ldapmedicalia`.

- [`scripts/restore_ldap.sh`](./scripts/restore_ldap.sh)  
  Script de restauración de la imagen y de los volúmenes desde los ficheros de backup.

## Documentación

Consulta el PDF `docs/PRODUCTO3_OpenLDAP_Docker.pdf` para ver:

- Instalación de Docker en Ubuntu.
- Creación de la red Docker y despliegue de los contenedores.
- Carga del LDIF con la estructura de Medicalia.
- Pruebas de acceso y gestión desde phpLDAPadmin.
