#!/bin/bash

for archivo in /etc/os-release /etc/hostname /etc/hosts /no-existe
do
	if [ -f "$archivo" ]; then
		echo "Existe: $archivo"
	else
		echo "No existe: $archivo"
	fi
done
