#!/bin/bash

i=1
soma=0

while [ "$i" -le 5 ]; do
    soma=$((soma + i))
    i=$((i + 1)) 
done
echo "Soma: $soma"
