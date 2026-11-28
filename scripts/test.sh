#!/bin/bash 
ls /tmp
STATUS=$?
if [ $STATUS -eq 0 ]; then
        echo "El comando anterior salio bien"
else 
        echo "El comando anterior fallo"
fi
