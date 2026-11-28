#!/bin/bash

for servicio in ssh cron cups NetworkManager
do
	if systemctl is-active --quiet "$servicio"; then
		echo "Servicio: $servicio - ACTIVO"
	else
		echo "Servicio: $servicio - INACTIVO"
	fi
done

