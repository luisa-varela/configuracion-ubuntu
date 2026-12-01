#!/bin/bash
while true;
do
echo ""
echo "================================"
echo "     ADMINISTRACION FIREWALL    "
echo "================================"
echo "1.consultar estado del firewall"
echo "2.activar firewall"
echo "3.desactivar firewall"
echo "4.configurar politicas predeterminadas"
echo "5.permitir un puerto TCP/UDP"
echo "6.bloquear un puerto TCP/UDP"
echo "7.salir"
echo ""

read -p "Introduce alguna opcion: " opcion

if ^[ "$opcion" = "1" ]; then
    sudo ufw status verbose
elif [ "$opcion" = "2" ]; then
    sudo ufw enable
elif [ "$opcion" = "3" ]; then
    sudo ufw disable
elif [ "$opcion" = "4" ]

echo ""
echo "POLITICAS PREDETERMINADAS"
echo "1.denegar conexiones salientes"
echo "2 permitir conexiones salientes"
echo "3.permitir conexiones entrantes"
echo "4.denegar conexiones entrantes"   
echo ""

    read -p "Introduce la politica predeterminada (1/2/3/4): " politica
    if [ "$politica" = "1" ]; then
        politica="deny outgoing"
    elif [ "$politica" = "2" ]; then
        politica="allow outgoing"
    elif [ "$politica" = "3" ]; then
        politica="allow incoming"
    elif [ "$politica" = "4" ]; then
        politica="deny incoming"
    else
        echo "Opcion invalida. Por favor, introduce un numero del 1 al 4."
        continue
    fi

elif [ "$opcion" = "5" ]; then
    read -p "Introduce el puerto a permitir: " puerto
    read -p "Introduce el protocolo (tcp/udp): " protocolo
    sudo ufw allow $puerto/$protocolo
elif [ "$opcion" = "6" ]; then
    read -p "Introduce el puerto a bloquear: " puerto
    read -p "Introduce el protocolo (tcp/udp): " protocolo
    sudo ufw deny $puerto/$protocolo
elif [ "$opcion" = "7" ]; then
    echo "Saliendo del script..."
else
    echo "Opcion invalida. Por favor, introduce un numero del 1 al 7."
fi

done