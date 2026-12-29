#!/bin/ash
printf "Digite o seu saldo: "
read -r saldo

if [ "$saldo" -gt 0 ]; then
    echo "Saldo positivo"
elif [ "$saldo" -eq 0 ]; then
    echo "Saldo zerado"
else
    echo "Saldo negativo"
fi
