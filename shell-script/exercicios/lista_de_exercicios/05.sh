#!/bin/sh
printf "Digite a nota (0 a 10): "
read -r nota

if [ "$nota" -ge 7 ]; then
    echo "Aprovado"
elif [ "$nota" -eq 5 -o 6 ]; then
    echo "Recuperação"
else
    echo "Reprovado"
fi
