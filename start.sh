#!/bin/sh
set -e

# Ensure EULA is accepted
echo "eula=true" > eula.txt

# Configure max-players in server.properties
if [ ! -f server.properties ]; then
    # If file doesn't exist, create it with the setting
    echo "max-players=$MAX_PLAYERS" > server.properties
else
    # If file exists, update or append the setting
    if grep -q "^max-players=" server.properties; then
        sed -i "s/^max-players=.*/max-players=$MAX_PLAYERS/" server.properties
    else
        echo "max-players=$MAX_PLAYERS" >> server.properties
    fi
fi

# Start the server
exec java $JVM_OPTS -jar /opt/minecraft/server.jar nogui