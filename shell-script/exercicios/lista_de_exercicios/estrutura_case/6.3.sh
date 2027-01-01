#!/bin/bash

printf "Digite um dia da semana (seg|ter|qua|qui|sex|sab|dom): "
read -r dia

case "$dia" in
    seg|ter|qua|qui|sex)
    echo "Dia útil" ;;
    sab|dom)
    echo "Fim de Semana" ;;
    *)
    echo "Dia inválido" ;;
esac
