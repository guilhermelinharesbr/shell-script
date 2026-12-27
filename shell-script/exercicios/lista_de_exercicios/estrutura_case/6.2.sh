#!/bin/bash

printf "Digite [1] para Iniciar, [2] para Pausar, [3] para Parar: "
read -r opcao

case "$opcao" in
    1) echo "Iniciar" ;; 
    2) echo "Pausar" ;;
    3) echo "Parar" ;;
    *)echo "Opção desconhecida" ;;
esac
