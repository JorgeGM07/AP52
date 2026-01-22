#!/bin/bash

while read usuario so procesos
do
    if [ "$so" = "Linux" ]
        then
            usLinux=$((usLinux+1))
            prLinux=$((prLinux+procesos))
    else
        usWindows=$((usWindows+1))
        prWindows=$((prWindows+procesos))
    fi
done < listado.txt

echo "Hay $usLinux usuarios de linux, con un total de $prLinux procesos."
echo "Hay $usWindows usuarios de windows, con un total de $prWindows procesos."