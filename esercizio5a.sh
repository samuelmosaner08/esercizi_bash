#!/bin/bash

echo "--- AREA & PERIMETRO QUADRATO ---"
echo ">lato: "
read l

perimetro=$((l*4))
area=$((l**2))

echo "Perimetro: $perimetro"
echo "Area: $area"
