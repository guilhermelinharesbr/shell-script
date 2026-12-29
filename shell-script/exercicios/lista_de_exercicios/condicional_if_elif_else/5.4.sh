#!/bin/ash
printf "Digite a porcentagem da bateria (%%): "
read -r bateria

if [ "$bateria" -ge 80 ]; then
    echo "Carga alta"
elif [ "$bateria" -ge 20 ]; then
    echo "Carga média"
else
    echo "Bateria fraca"
fi
