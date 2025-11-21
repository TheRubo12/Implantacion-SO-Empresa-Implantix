# Producto 2 – Gestión remota de incidencias: ¡El dominio se ha borrado!

En este producto se documenta la gestión de incidencias críticas en **Active Directory**
para Medicalia:

- Eliminación no autorizada de usuarios (grupo de almacén).
- Eliminación de Unidades Organizativas (Dirección, Operaciones) y equipos del dominio.
- Restauración del Directorio Activo desde copias de seguridad.
- Despliegue de un servidor de actualizaciones **WSUS**.
- Configuración de directivas de grupo (GPO) para:
  - Aplicar actualizaciones automáticas.
  - Instalar software de forma desatendida mediante paquetes MSI.

La guía paso a paso, capturas de pantalla e informes completos se encuentran en:

- `docs/PRODUCTO2_Gestion_incidencias_AD.pdf`

## Contenido principal

1. **Informes de incidencias**
   - Análisis de incidencias en AD (usuarios y UO eliminadas).
   - Pruebas (consultas AD, intentos de inicio de sesión, visor de eventos).
   - Medidas correctivas y preventivas (auditoría avanzada, restricciones de permisos, etc.).

2. **Manual de uso para Medicalia**
   - Cómo realizar copias de seguridad del Directorio Activo (estado del sistema).
   - Cómo restaurar el AD:
     - Restauración autoritativa (modo de servicios de directorio).
     - Restauración no autoritativa (uso de `bcdedit` y `wbadmin` desde PowerShell).
   - Instalación y configuración de **WSUS**.
   - Creación de GPO para Windows Update y para instalación automática de software.

## Scripts / comandos de ejemplo

En [`scripts/ejemplo_comandos_restauracion_AD.ps1`](./scripts/ejemplo_comandos_restauracion_AD.ps1)
tienes un pequeño guion con los comandos clave usados en el manual (para tenerlos
referenciados en texto).

> **Nota**: la restauración real se hace con asistentes gráficos y confirmaciones interactivas;
> este fichero sirve como recordatorio y apoyo para el técnico, no sustituye al procedimiento
> detallado del PDF.
