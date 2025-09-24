#!/bin/bash
cd /home/container

# Replace variables in the startup command, if any
# Pterodactyl will pass a STARTUP environment var
MODIFIED_STARTUP=`eval echo $(echo ${STARTUP} | sed -e 's/{{/${/g' -e 's/}}/}/g')`

echo "Running: ${MODIFIED_STARTUP}"
exec ${MODIFIED_STARTUP}
