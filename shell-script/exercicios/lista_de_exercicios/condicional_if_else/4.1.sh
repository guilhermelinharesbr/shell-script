#!/bin/bash
printf "Digite um número: "
read -r numero

if [ "$numero" -gt 10 ]; then
   echo "Maior que 10"
else 
   echo "10 ou menor"
fi
