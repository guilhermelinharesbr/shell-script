#!/bin/bash

pares=2

while [ "$pares" -le 6 ]; do
    echo "$pares"
    pares=$((pares + 2))
done
