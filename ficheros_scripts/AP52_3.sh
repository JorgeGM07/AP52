#!/bin/bash

while read dia litros
do
    totalPre=$((totalPre+litros))
    dias=$((dias+1))
done < precipitaciones.txt

media=$((totalPre/dias))

echo "Hay una media de $media litros al dia."