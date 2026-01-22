#! /bin/bash
contadorP=0
contadorI=1

while read numero
do
    div=$((numero % 2))
    if [ "$div" -eq 0 ]
        then
            echo "$numero es par"
            contadorP=$((contadorP+1))
    fi
done < numeros.txt
    
while read numero
do
    div=$((numero % 2))
    if [ "$div" -eq 1 ]
        then
            echo "$numero es impar"
            contadorI=$((contadorI+1))
    fi
done < numeros.txt

echo "Hay $contadorI numeros impares."
echo "Hay $contadorP numeros pares."