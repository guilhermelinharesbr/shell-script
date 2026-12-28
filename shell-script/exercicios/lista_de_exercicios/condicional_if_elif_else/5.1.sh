#!/bin/bash
printf "Digite a temperatura: "
read -r temperatura

if [ "$temperatura" -ge 30 ]; then
    echo "Quente"
elif [ "$temperatura" -ge 18 ]; then
    echo "Agradável"
else 
    echo "Frio"
fi
