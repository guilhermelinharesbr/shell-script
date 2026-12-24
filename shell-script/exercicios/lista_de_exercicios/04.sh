#!/bin/sh
printf "Digite sua idade: "
read -r idade
    
if [ "$idade" -ge 18 ]; then
    echo "Maior de idade"
else
    echo "Menor de idade"
fi
