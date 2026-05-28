# Guía paso a paso para asegurar Windows Server 2019

## 1. Preparación inicial
1. Identifica el rol exacto del servidor: AD, archivos, IIS, SQL, RDS, aplicaciones, impresión o mixto.
2. Elimina software, agentes y utilerías que no sean necesarios.
3. Crea un respaldo o snapshot antes del hardening.
4. Verifica que fecha, hora y zona horaria sean correctas.

## 2. Aplica actualizaciones
- Instala todos los parches acumulativos de Windows Server 2019.
- Actualiza controladores, firmware, runtime y software de terceros.
- Define una ventana de mantenimiento.
- Implementa un ciclo de parchado documentado.

## 3. Endurece cuentas y privilegios
- Usa cuentas nominales para administrar; evita compartir credenciales.
- Limita el grupo local Administrators al mínimo.
- Quita usuarios de Remote Desktop Users si no lo requieren.
- Renombra la cuenta Administrator local cuando aplique.
- Deshabilita Guest.
- Implementa MFA en accesos administrativos indirectos, VPN, jump server o plataformas integradas.

## 4. Configura políticas de seguridad
Revisa estas rutas de política:
- Local Security Policy
- Group Policy Management (si está unido a dominio)
- Security Options
- Account Policies
- User Rights Assignment
- Audit Policy Configuration

Configuraciones recomendadas:
- Longitud mínima de contraseña alta.
- Bloqueo de cuenta por intentos fallidos.
- Denegar inicio de sesión local a cuentas de servicio.
- Denegar inicio por RDP a cuentas no autorizadas.
- No almacenar contraseñas usando reversible encryption.
- Mostrar información mínima en pantalla de logon.

## 5. Refuerza red y firewall
- Activa Windows Defender Firewall en Domain, Private y Public.
- Deja reglas entrantes bajo enfoque deny-by-default.
- Permite únicamente puertos y orígenes requeridos.
- Restringe WinRM y RDP a IPs administrativas.
- Deshabilita SMBv1.
- Evalúa deshabilitar NetBIOS sobre TCP/IP y LLMNR si no son necesarios.
- Revisa NIC teaming, perfiles de red y bindings innecesarios.

## 6. Protege RDP
- Evita publicar RDP directo a Internet.
- Usa VPN, RD Gateway o bastion host.
- Habilita Network Level Authentication.
- Configura límite de sesiones inactivas.
- Habilita auditoría de inicios de sesión exitosos y fallidos.
- Considera cambiar el puerto solo como medida complementaria, no principal.

## 7. Reduce superficie de ataque
- Elimina roles, features y servicios no usados.
- Deshabilita Print Spooler si el servidor no imprime.
- Revisa servicios de terceros iniciando automáticamente.
- Depura tareas programadas obsoletas.
- Deshabilita AutoRun / AutoPlay.

## 8. Asegura PowerShell y administración
- Habilita transcripción de PowerShell.
- Activa Module Logging y Script Block Logging.
- Restringe PowerShell Remoting si no es necesario.
- Firma scripts críticos cuando sea viable.
- Centraliza logs de administración.

## 9. Activa protección del endpoint
- Verifica Microsoft Defender Antivirus y su motor actualizado.
- Habilita protección en tiempo real y basada en comportamiento.
- Programa escaneos.
- Minimiza exclusiones.
- Si usas EDR/XDR, valida políticas y telemetría.

## 10. Protege datos y archivos
- Usa BitLocker para discos del sistema o datos sensibles cuando aplique.
- Revisa permisos NTFS y shares con principio de mínimo acceso.
- Elimina shares abiertos a Everyone.
- Protege claves, certificados y respaldos.

## 11. Auditoría y monitoreo
Habilita auditoría avanzada para:
- Logon/Logoff
- Account Lockout
- Account Management
- Privilege Use
- Policy Change
- Process Creation
- Object Access (cuando sea necesario)

Además:
- Incrementa tamaño de Security Event Log.
- Reenvía eventos a un SIEM o Windows Event Forwarding.
- Monitorea eventos administrativos, creación de usuarios, cambios de grupos, instalación de servicios y fallos repetidos.

## 12. Respaldo y recuperación
- Configura respaldos automáticos.
- Mantén una copia desconectada o inmutable.
- Prueba restauraciones periódicas.
- Restringe acceso a software y repositorios de backup.

## 13. Validación final
1. Ejecuta nmap o un escaneo equivalente desde una red autorizada.
2. Corre un análisis de vulnerabilidades.
3. Compara la configuración con CIS Benchmark para Windows Server 2019.
4. Documenta excepciones operativas.
5. Agenda revisiones periódicas.

## Comandos útiles
### Deshabilitar SMBv1
```powershell
Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol
```

### Ver perfil de firewall
```powershell
Get-NetFirewallProfile
```

### Ver reglas habilitadas
```powershell
Get-NetFirewallRule | Where-Object Enabled -eq True
```

### Revisar miembros del grupo Administrators
```powershell
Get-LocalGroupMember -Group "Administrators"
```

### Consultar estado de Defender
```powershell
Get-MpComputerStatus
```

### Consultar servicios automáticos
```powershell
Get-Service | Where-Object StartType -eq 'Automatic'
```
