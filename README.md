# Scripts de Administración de Red y Firewall

## Descripción

Este proyecto incluye dos scripts Bash diseñados para facilitar tareas básicas de administración de redes y firewall en sistemas Linux. Los scripts proporcionan menús interactivos que permiten ejecutar operaciones comunes de gestión de red y seguridad utilizando herramientas estándar como `ip`, `ping`, `nmcli` y `ufw`.

## Archivos del proyecto

### admin_network.sh

Script de administración de red que permite realizar diversas tareas relacionadas con la configuración y diagnóstico de conectividad.

#### Funcionalidades

1. Consultar interfaces de red, direcciones IPv4, máscaras y puertas de enlace.
2. Agregar una segunda dirección IPv4 a una interfaz de red.
3. Eliminar una segunda dirección IPv4 de una interfaz de red.
4. Realizar pruebas de conectividad mediante ping.
5. Asociar una dirección IP al host denominado `servidor-empresa`.
6. Consultar los servidores DNS configurados en el sistema.
7. Configurar IPv4, máscara, puerta de enlace y DNS mediante `nmcli`.
8. Restaurar la configuración de red a DHCP.
9. Salir del programa.

### admin_firewall.sh

Script de administración de firewall basado en UFW (Uncomplicated Firewall).

#### Funcionalidades

1. Consultar el estado del firewall.
2. Activar el firewall.
3. Desactivar el firewall.
4. Configurar políticas predeterminadas.
5. Permitir puertos TCP o UDP específicos.
6. Bloquear puertos TCP o UDP específicos.
7. Salir del programa.

## Requisitos

- Sistema operativo Linux.
- Bash.
- Privilegios de administrador (sudo).
- UFW instalado.
- NetworkManager y nmcli.

## Uso

```bash
chmod +x admin_network.sh
chmod +x admin_firewall.sh

./admin_network.sh
./admin_firewall.sh
```

## Autor

Luisa María Varela Castrillón

## Licencia

Proyecto con fines educativos y de aprendizaje en administración de sistemas Linux.
