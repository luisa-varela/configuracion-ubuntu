#!/bin/bash
# este script sirve para consultar interfaces de red, ipv4, mascara y puerta de enlace.
# gestionar ip, agregar, eliminar una segunda ipv4 de la misma subred.
# hacer ping a localhost, a la puerta de enlace y a un host externo.
# asociar una IP al servidor-empresa y comprobar su resolucion.
# identificar los servidores DNS y comprobar su resolucion.
# configurar ipv4, mascara, puerta de enlace, y DNS mediante nmcli.
# restaurar la configuracion de red a su estado  original DHCP y verificar que se ha restaurado correctamente.

while true; do

echo === Administracion de red ===
echo 1. Consultar interfaces de red, ipv4, mascara y puerta de enlace.
echo 2. Gestionar IP: agregar, eliminar una segunda ipv4 de la misma subred.
echo 3. Hacer ping a localhost, a la puerta de enlace y a un host externo.
echo 4. Asociar una IP al servidor-empresa y comprobar su resolucion.
echo 5. Identificar los servidores DNS y comprobar su resolucion.
echo 6. Configurar ipv4, mascara, puerta de enlace, y DNS mediante nmcli.
echo 7. Restaurar la configuracion de red a su estado original DHCP y verificar que se ha restaurado correctamente.
echo 8. Salir
read -p "seleccione una opcion: " opcion

    if [ "$opcion" -eq 1 ]; then
        echo "Consultando interfaces de red, ipv4, mascara y puerta de enlace..."
        ip addr show
        ip route show
    elif [ "$opcion" -eq 2 ]; then
        echo "Gestionando IP: "
        echo "1.Agregar una segunda ipv4 de la misma subred..."
        echo "2. eliminar una segunda ipv4 de la misma subred..."
        read -p "seleccione una opcion: " opcion_ip
        if [ "$opcion_ip" -eq 1 ]; then
            read -p "Ingrese la interfaz de red (ejemplo: eth0): " interfaz
            read -p "Ingrese la segunda IP (ejemplo: 192.168.1  .100/24): " segunda_ip
            sudo ip addr add $segunda_ip dev $interfaz
            echo "Segunda IP agregada correctamente."
        elif [ "$opcion_ip" -eq 2 ]; then
            read -p "Ingrese la interfaz de red (ejemplo: eth0): " interfaz
            read -p "Ingrese la segunda IP a eliminar (ejemplo: 192.168.1.100/24): " segunda_ip
            sudo ip addr del $segunda_ip dev $interfaz
            echo "Segunda IP eliminada correctamente."
            else
                echo "Opcion no valida."
        fi  

    elif [ "$opcion" -eq 3 ]; then
                echo "Haciendo ping a localhost, a la puerta de enlace y a un host externo..."
                ping -c 4 localhost
                ping -c 4 $(ip route | grep default | awk '{print $3}')
                ping -c 4 8.8.8.8
    elif [ "$opcion" -eq 4 ]; then
                read -p "Ingrese la IP a asociar al servidor-empresa (ejemplo: 192.168.1.100): " ip_servidor
                echo "IP asociada al servidor-empresa: $ip_servidor" | sudo tee /etc/hosts
                echo "Comprobando resolucion de la IP asociada al servidor-empresa..."
                ping -c 4 servidor-empresa
    elif [ "$opcion" -eq 5 ]; then
                echo "Identificando servidores DNS..."
                cat /etc/resolv.conf
    elif [ "$opcion" -eq 6 ]; then
                echo "Configurando ipv4, mascara, puerta de enlace y DNS mediante nmcli..."
                # Implementar configuración con nmcli
    elif [ "$opcion" -eq 7 ]; then
                echo "Restaurando configuración de red a su estado original DHCP..."
                # Implementar restauración a DHCP
    elif [ "$opcion" -eq 8 ]; then
                echo "Saliendo del script..."
                exit 0
    else
                echo "Opcion no valida."
    fi
done