#!/bin/bash

printf "Digite [sim] para prosseguir ou [nao] para cancelar: "
read -r resposta

if [ "$resposta" = "sim" ]; then
    echo "Proseguindo..."
else
    echo "Cancelado"
fi
