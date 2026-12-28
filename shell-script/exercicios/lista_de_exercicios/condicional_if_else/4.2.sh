#!/bin/bash

printf "Digite a senha: "
read -r senha

if [ "$senha" -eq "1234" ]; then 
    echo "Senha correta"
else
    echo "Senha incorreta"
fi
