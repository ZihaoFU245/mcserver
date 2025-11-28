FROM eclipse-temurin:21-jre

# Store the server binary in a separate, non-volume directory
WORKDIR /opt/minecraft
COPY server.jar server.jar

# Work directory where the world, configs, etc. will live
WORKDIR /data

# Expose the default Minecraft port
EXPOSE 25565

# JVM options – this is your ~2G usable RAM profile
ENV JVM_OPTS="-Xms2G -Xmx2G"
ENV MAX_PLAYERS=5

# Copy startup script
COPY start.sh /opt/minecraft/start.sh
RUN chmod +x /opt/minecraft/start.sh

# Make /data a volume so world + configs persist
VOLUME ["/data"]

# Start server using the script
CMD ["/opt/minecraft/start.sh"]
