# ejemplo_comandos_restauracion_AD.ps1
# Comandos de referencia para restauración NO autoritativa del Directorio Activo

# 1. Configurar arranque en modo de reparación de servicios de directorio (DSRM)
bcdedit /set safeboot dsrepair

# (Reiniciar el servidor aquí)

# 2. Listar versiones disponibles de copias de seguridad del estado del sistema
wbadmin GET VERSIONS

# Apuntar el identificador de versión que queremos usar, por ejemplo:
# 11/14/2024-16:53

# 3. Iniciar la recuperación del estado del sistema (no autoritativa)
# Sustituye la fecha/hora por la de tu copia:
wbadmin START SYSTEMSTATERECOVERY -version:11/14/2024-16:53

# Confirmar con 'S' cuando lo solicite

# 4. Una vez finalizado y tras el reinicio, salir del modo seguro
bcdedit /deletevalue safeboot
