#!/bin/bash

echo "--- AREA & PERIMETRO QUADRATO ---"

perimetro=$(($1*4))
area=$(($1**2))

echo "Perimetro: $perimetro"
echo "Area: $area"