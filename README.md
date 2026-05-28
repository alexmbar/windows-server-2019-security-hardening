# Seguridad de Windows Server 2019

Guía práctica y ordenada para **asegurar (hardening)** un servidor con Windows Server 2019 en entornos reales.

## Objetivo

Este repositorio reúne pasos concretos para reducir superficie de ataque, mejorar monitoreo, endurecer accesos y establecer una base segura para servidores Windows 2019.

## Alcance

Incluye:
- Preparación inicial del servidor
- Actualizaciones y parches
- Hardening de cuentas y autenticación
- Políticas locales y de grupo
- Firewall y red
- RDP seguro
- PowerShell seguro
- Servicios y roles
- Antivirus / Microsoft Defender
- BitLocker y protección de datos
- Auditoría y registros
- Copias de seguridad
- Supervisión y respuesta
- Validación final

## Estructura

- [Checklist general](docs/checklist.md)
- [Guía paso a paso](docs/guia.md)
- [Plantilla de auditoría](docs/auditoria.md)
- [Scripts base](scripts/)

## Uso recomendado

1. Leer primero la guía paso a paso.
2. Ejecutar los cambios en un ambiente de pruebas.
3. Adaptar políticas a los roles del servidor.
4. Documentar toda excepción.
5. Revisar periódicamente la configuración.

## Importante

No todos los controles aplican igual a todos los servidores. Un controlador de dominio, un servidor de archivos, un servidor web y un host de aplicaciones requieren ajustes distintos.

## Licencia

MIT
