#!/bin/bash

printf "Digite um número, para descobrir se ele é Par ou Ímpar: "
read -r numero

resto=$((numero % 2))

if [ "$resto" = 0 ]; then
    echo "Par"
else 
    echo "Ímpar"
fi
