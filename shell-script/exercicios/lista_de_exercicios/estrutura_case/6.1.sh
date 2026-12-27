#!/bin/bash
printf "Digite uma cor: "
read -r cor

case "$cor" in
   vermelho|Vermelho|VERMELHO)
   echo "A cor digitada foi: Vermelho";;
   
   verde|Verde|VERDE)
   echo "A cor digitada foi: Verde";;
   
   azul|Azul|AZUL)
   echo "A cor digitada foi: Azul";;
   
   *)
   echo "Cor desconhecida"
   ;;
esac
