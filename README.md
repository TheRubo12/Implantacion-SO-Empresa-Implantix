# Implantación del sistema operativo de una empresa – Proyecto Implantix (Medicalia)

Repositorio de la asignatura **Implanta el sistema operativo de una empresa (FP.045)**  
para la empresa ficticia **Medicalia**, realizado por el grupo **Implantix**.

Incluye documentación, manuales, scripts y ficheros de configuración de los siguientes productos:

- **Producto 1 – Visión general e implantación inicial** (explicación en vídeo).
- **Producto 2 – Gestión remota de incidencias: ¡El dominio se ha borrado!**
- **Producto 3 – Implementación del servicio de directorios con OpenLDAP en Docker.**
- **Producto 4 – Configuración de un ERP Odoo en Windows y Ubuntu.**

Los informes completos en PDF y materiales de apoyo están en el directorio [`docs/`](./docs).

---

## Tecnologías y servicios

- **Windows Server**
  - Active Directory Domain Services
  - Copias de seguridad de estado del sistema y restauración autoritativa/no autoritativa
  - WSUS (Windows Server Update Services)
  - Directivas de grupo (GPO) para actualizaciones e instalación desatendida de software

- **GNU/Linux (Ubuntu) + Docker**
  - Instalación de Docker CE y plugins de `docker-compose`
  - Contenedores **osixia/openldap** y **osixia/phpldapadmin**
  - Redes Docker dedicadas, volúmenes y estrategias de backup/restore de contenedores

- **ERP / Aplicaciones**
  - **Odoo** desplegado en entornos Windows y Ubuntu
  - Modelado de empleados, productos farmacéuticos, proveedores y clientes
  - Exploración de módulos adicionales: e-commerce, proyectos y email marketing

---

## Estructura del proyecto

- [`producto1-vision-general/`](./producto1-vision-general)  
  Enlace y descripción del **Producto 1** (vídeo de explicación general del escenario Implantix–Medicalia).

- [`producto2-gestion-incidencias-ad-wsus/`](./producto2-gestion-incidencias-ad-wsus)  
  Documentación y ejemplo de comandos para:
  - Diagnóstico de incidencias en Active Directory.
  - Copias de seguridad del estado del sistema.
  - Restauración autoritativa y no autoritativa del Directorio Activo.
  - Instalación y configuración de WSUS.
  - GPOs para actualizaciones e instalación desatendida de paquetes MSI.

- [`producto3-openldap-docker/`](./producto3-openldap-docker)  
  Manual y ficheros para desplegar **OpenLDAP en Docker** con phpLDAPadmin,  
  incluyendo `docker-compose.yml`, scripts de backup/restore y el LDIF con la estructura de Medicalia.

- [`producto4-erp-odoo/`](./producto4-erp-odoo)  
  Manual de usuario de **Odoo** para Medicalia y dataset de empleados, productos,
  proveedores y clientes que se cargan en el ERP.

---

## Cómo usar este repositorio

1. Clona el repo:

   ```bash
   git clone https://github.com/<tu-usuario>/Implantacion-SO-Empresa-Implantix.git
   cd Implantacion-SO-Empresa-Implantix
   ```

2. Los PDF originales de cada producto ya van incluidos en el directorio `docs/`.

3. Entra en cada subdirectorio para ver manuales, ficheros de configuración y scripts
   relacionados con cada producto.
