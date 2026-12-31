#!/bin/bash
entrada=""

until [ "$entrada" = "ok"  ]; do
    printf "Digite ok: "
    read -r entrada
done
echo "Tudo certo!"
