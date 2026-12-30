#!/bin/bash

contador=1

while [ "$contador" -le 3  ]; do
    echo "$contador"
    contador=$((contador + 1))
done
