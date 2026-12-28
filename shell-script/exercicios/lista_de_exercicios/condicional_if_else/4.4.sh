#!/bin/bash

printf "Digite um número: "
read -r numero

if [ "$numero" -eq 0 ]; then
    echo "Zero"
else
    echo "Diferente de zero"
fi
