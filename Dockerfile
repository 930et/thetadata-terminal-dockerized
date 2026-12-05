FROM eclipse-temurin:24-jre-noble

WORKDIR /opt/thetadata

# ThetaData publishes only the latest jar; its checksum records which version this image holds.
ADD https://downloads.thetadata.us/ThetaTerminalv3.jar ThetaTerminalv3.jar
RUN sha256sum ThetaTerminalv3.jar > ThetaTerminalv3.jar.sha256

EXPOSE 25503

ENTRYPOINT ["/bin/sh", "-c", "cat ThetaTerminalv3.jar.sha256 && exec java -jar ThetaTerminalv3.jar --api-key \"$THETADATA_API_KEY\""]
