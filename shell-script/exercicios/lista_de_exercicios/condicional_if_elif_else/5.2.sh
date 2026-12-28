#!/bin/bash

printf "Digite a velocidade: "
read -r velocidade

if [ "$velocidade" -gt 80 ]; then
    echo "Acima do limite"
elif [ "$velocidade" -ge 60 ]; then
    echo "Atenção"
else
    echo "Dentro do limite"
fi
