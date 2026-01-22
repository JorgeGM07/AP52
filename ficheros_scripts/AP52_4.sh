#!/bin/bash
diaAct=0

while read dia litros
do

    if [ "$litros" -eq 0 ]
    then
        diaAct=$((diaAct+1))
        if [ "$diaAct" -gt 7 ]
        then
            diaAct=$((1))
        fi

        if [ "$diaAct" -eq 1 ]
        then
            echo "El lunes $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 2 ]
        then
            echo "El martes $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 3 ]
        then
            echo "El miercoles $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 4 ]
        then
            echo "El jueves $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 5 ]
        then
            echo "El viernes $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 6 ]
        then
            echo "El sabado $dia no hubo precipitaciones"
        elif [ "$diaAct" -eq 7 ]
        then
            echo "El domingo $dia no hubo precipitaciones"
        fi
    else
        diaAct=$((diaAct+1))
        if [ "$diaAct" -gt 7 ]
            then
                diaAct=$((1))
        fi
    fi
done < precipitaciones.txt