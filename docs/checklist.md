# Checklist de hardening para Windows Server 2019

## 1. Inventario y preparación
- [ ] Definir rol del servidor y aplicaciones instaladas
- [ ] Registrar hostname, IP, VLAN, puertos y responsables
- [ ] Confirmar acceso administrativo controlado
- [ ] Tomar snapshot o respaldo previo a cambios
- [ ] Sincronizar hora con fuente confiable

## 2. Actualización del sistema
- [ ] Instalar últimas actualizaciones de Windows
- [ ] Actualizar drivers, firmware y agentes críticos
- [ ] Habilitar estrategia de parchado mensual
- [ ] Retirar software obsoleto o no usado

## 3. Cuentas y autenticación
- [ ] Renombrar o deshabilitar cuentas predeterminadas que no se usen
- [ ] Usar contraseñas robustas y únicas
- [ ] Limitar miembros de Administrators
- [ ] Aplicar principio de mínimo privilegio
- [ ] Usar cuentas separadas para administración y uso diario
- [ ] Habilitar MFA donde sea posible
- [ ] Restringir inicio de sesión local y por RDP

## 4. Políticas de seguridad
- [ ] Aplicar política de bloqueo de cuenta
- [ ] Configurar longitud y complejidad de contraseña
- [ ] Definir caducidad según política organizacional
- [ ] Deshabilitar almacenamiento reversible de contraseñas
- [ ] Configurar User Rights Assignment
- [ ] Deshabilitar invitados y accesos innecesarios

## 5. Red y firewall
- [ ] Habilitar Windows Defender Firewall en todos los perfiles
- [ ] Permitir solo puertos requeridos
- [ ] Restringir RDP por IP o VPN
- [ ] Deshabilitar SMBv1
- [ ] Revisar uso de SMB signing
- [ ] Deshabilitar protocolos inseguros (LLMNR, NetBIOS si no se requiere)
- [ ] Cerrar servicios expuestos innecesarios

## 6. RDP y acceso remoto
- [ ] Cambiar exposición pública por VPN o bastion host
- [ ] Habilitar NLA
- [ ] Limitar usuarios con acceso RDP
- [ ] Configurar tiempos de desconexión e inactividad
- [ ] Habilitar auditoría de inicios de sesión
- [ ] Evaluar Remote Credential Guard

## 7. Servicios y roles
- [ ] Desinstalar roles y features no usados
- [ ] Deshabilitar servicios innecesarios
- [ ] Revisar tareas programadas
- [ ] Eliminar herramientas inseguras o heredadas

## 8. PowerShell y ejecución
- [ ] Habilitar PowerShell logging
- [ ] Habilitar Script Block Logging
- [ ] Establecer Execution Policy adecuada
- [ ] Restringir PowerShell remoto si no se usa
- [ ] Implementar Constrained Language Mode cuando aplique

## 9. Defender y antimalware
- [ ] Verificar Microsoft Defender activo
- [ ] Programar escaneos
- [ ] Configurar exclusiones mínimas y justificadas
- [ ] Habilitar protección en tiempo real
- [ ] Habilitar protección contra manipulación si aplica

## 10. Protección de datos
- [ ] Cifrar discos con BitLocker donde aplique
- [ ] Proteger respaldos
- [ ] Restringir permisos NTFS y shares
- [ ] Revisar carpetas compartidas expuestas

## 11. Auditoría y registros
- [ ] Habilitar auditoría avanzada
- [ ] Aumentar tamaño de logs críticos
- [ ] Reenviar eventos a SIEM o colector central
- [ ] Monitorear eventos de seguridad relevantes
- [ ] Revisar creación de usuarios, cambios de grupos y fallos de login

## 12. Respaldo y recuperación
- [ ] Definir RPO y RTO
- [ ] Probar restauración
- [ ] Mantener copia offline o inmutable
- [ ] Proteger consola de respaldo

## 13. Validación final
- [ ] Ejecutar escaneo de vulnerabilidades
- [ ] Revisar puertos abiertos
- [ ] Validar cumplimiento con CIS / benchmark interno
- [ ] Documentar excepciones y riesgos residuales
