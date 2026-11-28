FROM eclipse-temurin:21
ENV MINDUSTRY_VERSION=2026.10.X38

RUN mkdir -p /app /data
ADD https://github.com/TinyLake/MindustryX/releases/download/v${MINDUSTRY_VERSION}/server-${MINDUSTRY_VERSION}.jar /app/server-release.jar

EXPOSE 6567/tcp 6567/udp
VOLUME [ "/data" ]
WORKDIR /data
ENTRYPOINT ["java", "-jar", "/app/server-release.jar"]
CMD [ "host" ]