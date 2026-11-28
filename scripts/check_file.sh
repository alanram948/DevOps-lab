#!/bin/bash

if [ $# -eq 0 ]; then
	echo "Sin argumentos"
	exit 1
else

	if [ -f $1  ]; then
		echo "Este archivo existe: $1"
		exit 0
	else
		echo "El archivo no existe: $1"
		exit 2
	fi
fi
